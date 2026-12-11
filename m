Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010546;
	b=PcZYgFFjd86am7nDoIMy8APBa5GFiyAtinhC8Nz3oqdQhkH5qmRMXMlBV1T7QjoQDwqc
	 SBHHJQcBt9coSyuRTdNG9wa5GknbC2mAxC/9byt2kzNTi88rBZBm294IXK1Ms8IwOv8ug
	 IFkWOynaYhU5G9IMnP8NWiOr4WPXq63DkAVxIAVOz2r3jOl5E7s7gtPZ753cMBZhzYT9I
	 GqokGOgEfHZYG+vPrqp3HFySspy9J0iGXd+o50zMYchhzzXmlEtrfD2xvaUYy395K9fHH
	 MRD1CG6R4BIuP5/AOf3+MdLDN5ijd+AvsVLPfuOfgBtwdYL5j9TXPHqdhDay8KzZw9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5UlMSW8TVBxuXM+r8A/4ZZOmZ8tTBkEpI34l01m8NIM=;
	b=eoNblgWqQctxPvy2354iWK7CRCMBXBsBGyeHJwc5xIcf1+BuDP+7hE47v7b5NnyPceSx
	 gSIxYq1rHT0hM4kdushP/sZBV5HBSo9K0Ws3aSCw+mCDV5Kum580jYKzSX8QzTEfg9I3v
	 h9ep1Z3bTQN1wMXY/EpNBYnlfXck0QZqASuet/tmLx9oTOgS1t94bozZGm8PcPY1YXeYi
	 obu4/A4TEHzmxfUN3P9RaK7jnQ2F8A3xLkEp8MvxmM9f8gLowi/6knhtkHOEqizGo/i7j
	 Zh0Q3zmTcwf+CiYStI1XOTjeQw9PEypvz1UODf3H2UG9O2lbjQBY8EK4l5AchMcjHZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AJHHm2v2;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6C2D606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:35:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6C2D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AJHHm2v2
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so5880915e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:35:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797010544; x=1797615344; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5UlMSW8TVBxuXM+r8A/4ZZOmZ8tTBkEpI34l01m8NIM=;
        b=AJHHm2v2R5/dRVeJ5kbXlS085pVtc7p1iW/DHwFL61qM0AYDnA9AKMSPkN1MK5zXzp
         YmpPu/TulvgEUHD9LsTmZj+nd0oG7VEqpzKG1oFWEg8YymV8SOGSzbJpxF+SDD+fqDnX
         T9hDNvr7rSVNch5D1ko6B9AzV352khGgaC/23zS4W24sQsKh6KuGrDjI/zZLShiSIgNw
         21C1TjFsAY5b7Y18079neX9uLv7w/6HSCw/OVejUd4ro+B/dIQj7opiSvFCa0Phpukgo
         qWqluw42En90Skisy8VLZKLQPvpDb1wWjjhCTQHFGddc+jD/obz+GYK5vTCPTU8MBFB8
         MR6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797010544; x=1797615344;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5UlMSW8TVBxuXM+r8A/4ZZOmZ8tTBkEpI34l01m8NIM=;
        b=IH+pnY/nRUWZdQJq8kYBGyG1N1fUISMuK46dHkckZgvScIgqoja6Bid1hONkspCCDH
         xRkJXREPdB0NY0L7mOKL+Cxz3tS8oivuhmk03uoW9BaU2i3/vH/WlIMDQZxO3pxn6ADJ
         qN5lgwxDECsXFzlH2x3/TiBQO6DYVSI1XmYGtHMlxz8ZEG/jYNQyOdX8Aqj6hulgOb0h
         +y/zGIk/Gxn7pG8mliG2zuzcYMnQnN/jA5/6Dc+wjmVJZjTsYbljbcXmP2IJXLcECDN8
         KfMuMjruIQyLcUOHcM5J3CR9hvlfaPDh/8pDmAhM2tThle3l5wzSDaMX/qpawdYAfwOq
         F0/w==
X-Forwarded-Encrypted: i=1; AL+hErGKhCfuBFf4d4vzpKmpCX2GOv1TLdcXfXar6DqVziTcO2dOo9w8VkL8KkRURprwisDtovuBRCyVSXXKmFA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9gMa+EdFlfR97Tft4ZrzqgDuNklkhn0GaVy2quBv5xWQPGtqTf
	++Bi96X5x8I+8MrYmSu8CC/HxqtrgZrMl2MPcv+sCNH1Fv8ad1jazswzwiNpPZB7xBM=
X-Gm-Gg: AZFdTZcf8+gEbl6Oan1Beu3mj12vWKshSBZCXZ3AjHkADyIQt2y/TvNmytDa7FBLgTH
	U1Ou3lceCufw9zv+20r1SSkqE/SpkQ0dLChbvNtMTdhunaRgOEPNEaS5UpUq/fYCQfBgK6BOHJt
	Tti8B90+NpHbDeYYEpCU4rrv5LNIJIEsNcVSFh6SLuxKcDMBLyOACKMKF69JvwPSD23S+EisJHL
	V5vSqS8lsm7M0CPu4ey4RCFwPz38osbllsNPs+xhRFNDlCGK4SoYmL5X1qQg+gTUTKrXJuyLH/5
	sLbK1ujZmR/QvZg+JcHG9WSBFt1IN6+LfcoVNiBRwlGiu43tUqVjtB+kMasXq64tx65olZCdFgN
	n8s6whYlm+4iBZVNOliL0F7lkTaG4hI7K7SZ/xfBueEIuQuBgvGjRcBipMCiKwbsDYuGJAK/m/A
	WsjQIt8MHHD+CWKTu3eAcsz4hNQ6GebjJePG1Tgq2AIsqK97n+60M+HFUiAu6f/zD5VXd3OwpBq
	giBNLZFGgKau8zecSGnQwV2FpQXzKpYHTJa3LPCIqWoL4UWnEIlijXn7iOJXe+2ErKJ6iJlqm+r
	mzFs2Ofp/hJ9mZAsQKq56sTI2eAdNb97Ew==
X-Received: by 2002:a05:600c:470a:b0:4bc:29f5:f2d3 with SMTP id 5b1f17b1804b1-4bc29f604b1mr56082965e9.11.1797010544047;
        Fri, 11 Dec 2026 09:35:44 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7a242sm6891943f8f.25.2026.12.11.09.35.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 09:35:43 -0800 (PST)
Message-ID: <38653315-6ee5-4737-95a7-c89722dac5f1@linaro.org>
Date: Fri, 11 Dec 2026 17:35:42 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 02/11] perf pmu-events: Ignore backup and non-event
 JSON files in metric.py
To: Ian Rogers <irogers@google.com>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>
References: <20261211022943.4144106-1-irogers@google.com>
 <20261211022943.4144106-3-irogers@google.com>
 <039d27d9-4385-43eb-ae07-3e903770b198@linaro.org>
 <CAP-5=fUSb+z0m3_OYt=1GfeiYOo6+Q7J-K5RgcsxnuxGd7Nn9w@mail.gmail.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <CAP-5=fUSb+z0m3_OYt=1GfeiYOo6+Q7J-K5RgcsxnuxGd7Nn9w@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 11/12/2026 16:40, Ian Rogers wrote:
> On Fri, Dec 11, 2026 at 7:07 AM James Clark <james.clark@linaro.org> wrote:
>>
>>
>>
>> On 11/12/2026 02:29, Ian Rogers wrote:
>>> LoadEvents() in metric.py scans model directories and their parent
>>> architecture tree for any filename ending in ".json". Editor lockfiles
>>> and backup files ending in ".json", such as Emacs dangling symlinks
>>> (".#cache.json"), hidden files (".cache.json"), multi-dot backups
>>> ("cache.bak.json"), or git mergetool backups ("cache_BACKUP_*.json"),
>>> can crash LoadEvents() with FileNotFoundError or pollute the loaded
>>> event set. Likewise, metricgroups.json files contain JSON objects
>>> rather than event arrays, and leftover generated files
>>> (extra-metrics.json, extra-metricgroups.json, legacy-cache.json) do not
>>> define raw PMU events.
>>>
>>> Add reusable IsValidDirName() and IsValidJsonFilename() helpers along
>>> with _iter_event_dicts() to filter filenames, check os.path.isfile()
>>> before opening, verify parsed JSON is a list of dicts before reading
>>> event keys, and prune empty or dotted/hidden subdirectories during
>>> os.walk().
>>>
>>> Fixes: 6bd6c5ef6c7a ("perf jevents: Add load event JSON to verify and allow fallbacks")
>>> Fixes: e205952db771 ("perf jevents: Validate that all names given an Event")
>>> Signed-off-by: Ian Rogers <irogers@google.com>
>>> ---
>>>    tools/perf/pmu-events/metric.py | 105 ++++++++++++++++++++++----------
>>>    1 file changed, 74 insertions(+), 31 deletions(-)
>>>
>>> diff --git a/tools/perf/pmu-events/metric.py b/tools/perf/pmu-events/metric.py
>>> index 5a8418347fcb..c62d0f10948f 100644
>>> --- a/tools/perf/pmu-events/metric.py
>>> +++ b/tools/perf/pmu-events/metric.py
>>> @@ -6,13 +6,70 @@ import json
>>>    import os
>>>    import re
>>>    from enum import Enum
>>> -from typing import Dict, List, Optional, Sequence, Set, Tuple, Union
>>> +from typing import Any, Dict, Iterator, List, Optional, Sequence, Set, Tuple, Union
>>>
>>>    all_pmus: Set[str] = set()
>>>    all_events: Set[str] = set()
>>>    experimental_events: Set[str] = set()
>>>    all_events_all_models: Set[str] = set()
>>>
>>> +# Generated JSON filenames written into the output tree rather than checked in.
>>> +GENERATED_JSON_NAMES = frozenset({
>>> +    'legacy-cache.json',
>>> +    'extra-metrics.json',
>>> +    'extra-metricgroups.json',
>>> +})
>>> +
>>> +# Backup files created by git mergetool end in .json and would otherwise look
>>> +# like valid topic tables.
>>> +_MERGETOOL_BACKUP_RE = re.compile(r'_(?:BACKUP|BASE|LOCAL|REMOTE)_\d+\.json$')
>>
>> This is probably ok, but does seem slightly fragile and potentially
>> incomplete. Could we not use git to report if the json folder tree is
>> dirty? As far as I know we already pretty much require git as part of
>> the build.
>>
>> Practically, I'm sure someone won't add any real metrics like
>> "_BASE1...json", but at the same time other things like shell test
>> discovery is vulnerable to the same problem, so fixing it here with a
>> hard coded list doesn't feel right.
> 
> Good point — a hardcoded pattern can't catch every possible stray file.
> Two constraints keep us from relying purely on git:
> 
> 1. Tarball/distro builds (including `make tarpkg`) and standalone runs
>     like `tests/shell/jevents_bad_key.sh` don't have a `.git` directory
>     (similar to how `util/PERF-VERSION-GEN` falls back when `.git` isn't
>     present).

Isn't it ok to do a bad build in a tarball build where someone has a 
dirty checkout? Seems like an unlikely scenario. I imagine files dropped 
in the tree would be mostly from development which implies presence of 
git. It doesn't have to be perfect.

> 2. Filtering strictly to tracked files (`git ls-files`) would silently
>     skip a newly added untracked `.json` file while developing new PMU
>     events before `git add`, and we still need the structural/generated
>     checks (`os.path.isfile()`, `isinstance(data, list)`, dotfiles, and
>     `GENERATED_JSON_NAMES` for old->new in-tree bisects).

Yeah that could be annoying, I didn't think of that.

I don't know how obvious it would be if we added something like a readme 
in the json root to say "Only checked in files are considered for the 
build"? It's not such a different requirement than for source files, for 
those only ones manually added to the Makefiles are actually compiled. I 
suppose the nuclear option is to have a hardcoded list of json files in 
a Makefile that's passed to the generator script? That would match the C 
build rules, and could be less annoying than some of the obvious 
problems we've had with json file discovery. I don't think agents would 
have an issue with keeping it up to date. And that also solves a lot of 
stale build issues when there are deleted files, because you have to 
explicitly remove them from the list.

> 
> How about a compromise: when inside a git worktree, have `jevents.py`
> check `git ls-files --others --exclude-standard` under the arch
> directory (only when `pmu-events.c` is actually regenerated, so zero
> overhead on incremental builds) and emit a warning if untracked files
> are present, while keeping the filename check as the fallback for
> non-git builds / dangling lockfiles / bisect leftovers? Or if you and
> Namhyung prefer keeping v4 as-is (or dropping `_MERGETOOL_BACKUP_RE`
> and relying on the git warning), I'm happy to go either way.

I would say a warning for git worktrees and no fallback at all for 
non-git. I'd prefer simplicity over other things like speed and 
completeness, but I'm also not that set on anything in particular.

> 
> Thanks,
> Ian
> 
>>> +
>>> +
>>> +def IsValidDirName(name: str) -> bool:
>>> +  """Return True if a directory under arch/ should be traversed."""
>>> +  return bool(name) and '.' not in name
>>> +
>>> +
>>> +def IsValidJsonFilename(name: str, skip_generated: bool = False) -> bool:
>>> +  """Return True if filename looks like a PMU event/metric JSON table.
>>> +
>>> +  Skips hidden dotfiles (including Emacs '.#*' lockfiles), multi-dot backup
>>> +  copies (e.g. 'cache.bak.json', 'cache.orig.json'), git mergetool backups,
>>> +  and optionally generated filenames when scanning checked-in sources.
>>> +  """
>>> +  if name.startswith('.') or not name.endswith('.json'):
>>> +    return False
>>> +  if name.count('.') != 1 or _MERGETOOL_BACKUP_RE.search(name):
>>> +    return False
>>> +  if skip_generated and name in GENERATED_JSON_NAMES:
>>> +    return False
>>> +  return True
>>> +
>>> +
>>> +def _is_valid_event_json(filename: str) -> bool:
>>> +  """Return True if filename is a checked-in PMU event JSON table."""
>>> +  return (IsValidJsonFilename(filename, skip_generated=True) and
>>> +          not filename.endswith('metricgroups.json'))
>>> +
>>> +
>>> +def _iter_event_dicts(directory: str, filename: str) -> Iterator[Dict[str, Any]]:
>>> +  """Yield event dicts from a valid checked-in event JSON file."""
>>> +  path = os.path.join(directory, filename)
>>> +  if not (_is_valid_event_json(filename) and os.path.isfile(path)):
>>> +    return
>>> +  try:
>>> +    with open(path, encoding="utf-8") as f:
>>> +      data = json.load(f)
>>> +  except json.decoder.JSONDecodeError:
>>> +    # Ignore partially written JSON files if present.
>>> +    return
>>> +  if not isinstance(data, list):
>>> +    return
>>> +  for x in data:
>>> +    if isinstance(x, dict):
>>> +      yield x
>>> +
>>> +
>>>    def LoadEvents(directory: str) -> None:
>>>      """Populate a global set of all known events for the purpose of validating Event names"""
>>>      global all_events
>>> @@ -25,38 +82,24 @@ def LoadEvents(directory: str) -> None:
>>>          "instructions",
>>>      }
>>>      for file in os.listdir(os.fsencode(directory)):
>>> -    filename = os.fsdecode(file)
>>> -    if filename.endswith(".json"):
>>> -      try:
>>> -        with open(f"{directory}/{filename}", encoding="utf-8") as f:
>>> -          for x in json.load(f):
>>> -            if "Unit" in x:
>>> -              all_pmus.add(x["Unit"])
>>> -            if "EventName" in x:
>>> -              all_events.add(x["EventName"])
>>> -              if "Experimental" in x and x["Experimental"] == "1":
>>> -                experimental_events.add(x["EventName"])
>>> -            elif "ArchStdEvent" in x:
>>> -              all_events.add(x["ArchStdEvent"])
>>> -      except json.decoder.JSONDecodeError:
>>> -        # The generated directory may be the same as the input, which
>>> -        # causes partial json files. Ignore errors.
>>> -        pass
>>> +    for x in _iter_event_dicts(directory, os.fsdecode(file)):
>>> +      if "Unit" in x:
>>> +        all_pmus.add(x["Unit"])
>>> +      if "EventName" in x:
>>> +        all_events.add(x["EventName"])
>>> +        if "Experimental" in x and x["Experimental"] == "1":
>>> +          experimental_events.add(x["EventName"])
>>> +      elif "ArchStdEvent" in x:
>>> +        all_events.add(x["ArchStdEvent"])
>>>      all_events_all_models = all_events.copy()
>>> -  for root, _, files in os.walk(directory + ".."):
>>> +  for root, dirs, files in os.walk(directory + ".."):
>>> +    dirs[:] = [d for d in dirs if IsValidDirName(d)]
>>>        for filename in files:
>>> -      if filename.endswith(".json"):
>>> -        try:
>>> -          with open(f"{root}/{filename}", encoding="utf-8") as f:
>>> -            for x in json.load(f):
>>> -              if "EventName" in x:
>>> -                all_events_all_models.add(x["EventName"])
>>> -              elif "ArchStdEvent" in x:
>>> -                all_events_all_models.add(x["ArchStdEvent"])
>>> -        except json.decoder.JSONDecodeError:
>>> -          # The generated directory may be the same as the input, which
>>> -          # causes partial json files. Ignore errors.
>>> -          pass
>>> +      for x in _iter_event_dicts(root, filename):
>>> +        if "EventName" in x:
>>> +          all_events_all_models.add(x["EventName"])
>>> +        elif "ArchStdEvent" in x:
>>> +          all_events_all_models.add(x["ArchStdEvent"])
>>>
>>>
>>>    def CheckPmu(name: str) -> bool:
>>

