<%
import datetime
import re

def snake_case(s):
    # Преобразуем "CreateTasksTable" в "create_tasks_table"
    s1 = re.sub('(.)([A-Z][a-z]+)', r'\1_\2', s)
    return re.sub('([a-z0-9])([A-Z])', r'\1_\2', s1).lower()

revision_id = context.get_revision() or "%(rev)s"
down_revision = context.get_down_revision()
if down_revision is None:
    down_revision = 'None'
%>
"""${message}

Revision ID: ${revision_id}
Revises: ${down_revision}
Create Date: ${datetime.datetime.now().strftime("%Y-%m-%d %H:%M:%S")}
"""
from alembic import op
import sqlalchemy as sa


# revision identifiers, used by Alembic.
revision = '${revision_id}'
down_revision = ${down_revision}
branch_labels = None
depends_on = None


def upgrade():
    ${upgrades if upgrades else "pass"}


def downgrade():
    ${downgrades if downgrades else "pass"}
