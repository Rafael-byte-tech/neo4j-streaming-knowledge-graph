
## 3. **Create docs/description.md**
```markdown
# Graph Model Documentation

## Entities
- **User**: Platform users who watch content
- **Movie**: Individual movies
- **Series**: TV series
- **Genre**: Content categories
- **Actor**: Cast members
- **Director**: Content directors

## Relationships
- **WATCHED**: User watches content (with rating property)
- **ACTED_IN**: Actor appears in content
- **DIRECTED**: Director directs content
- **IN_GENRE**: Content belongs to genre

## Properties
- Users: id, name
- Movies/Series: id, title, year
- WATCHED: rating (1-5 scale)