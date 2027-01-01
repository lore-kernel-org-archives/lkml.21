Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798826644;
	b=4xwAybHqIZxBdNu/hTFLEy0NNaem0rSIXrL+fh5TZ+K5ybFdc3ZtRiJcPtPXMjR2rq5L
	 K2ilyDDDgB/YdaNcp5jcN5PC2p8svaAVSdV4ArKL3WQtkUu4HadG9K/1UxJSmgFj8GANG
	 ZK5zc4RXViwREAPom3n3UPWLdjZoJM0eQqWa6EdT1qjMsaBNPD7Pb4bK1wVW4dCkZp6fC
	 qnXybcMeKRgw9h1EZtHn0D+Im1LPye/eVF2bbDxamGr3lwo+m08MR4vVDQI0keAF4mj3q
	 5lqpXTdqBBzo/1hNMsCTKyUK3HAnmLGbonNnyat0g9VmMMmpyKu/DSrZZXHogo1bYmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798826644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=KdNgSiXMWV/tv/Cm9ntbZG5X6/Nb1lwNyPz70sQyDe4=;
	b=mdrWLWGAbDLBkgZuBSd5cjBJ59BidKFg861y/4lJEaoW8g6ERMs1QFGNBVaEuIOv5BNp
	 kM0acrEREr4OpyJIvA7sUictrOldEo6PtvQR/C2F5q1J361XLS3fG/aetIJ2+NTUdcoDN
	 X16HjtMMQcrG78oz7Cxo1UiObyEw7RPDSoHToB6Cb+XigAXe3yeRAUnfQ4GN7gOgC16Zm
	 XxjpoeS8wO2BevDd7PdqBBUuE1YATq5OVzSjWCfPolbMLDGrB+doMQ4WSxPhDyK8Qq+7w
	 fTGHoGz1W8Alg3LZpMGOv2tidKgZP8EwYSXRq3K6K5N5TRzUYr+fddF5Rq+Yrs7My6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XaIIGqBi;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCBCF606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 18:04:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCBCF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XaIIGqBi
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4f21e863430so115686f8f.2
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 10:04:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798826642; x=1799431442; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KdNgSiXMWV/tv/Cm9ntbZG5X6/Nb1lwNyPz70sQyDe4=;
        b=XaIIGqBipWmLs6ZkWmPlTdGy+wHHoYhr4eobOarOdZ9ceOu79RHaDK5iiPRnv5lqRe
         MPy88K8nef8V/YbA91Cg4IJhk6wtPbMZfvaP/SCSIXtBj4jeotZFGkSuskS1xVCzdhuv
         SFDWcHkMqoIzpXfyj5vSkXY/Rbx7pJb3vcyzFJB9cvEjr65F+xv/URNyesDs7BS/FBfw
         tNc0J5wORZ7aIoJ7iBGdg9VrEA6ApuJbjH6Rt5aYkZ1t6uxJpo9vht+Qt4g/5fsQKLA8
         zDWmn+4y3asJhYffq6Rk0GUcHHi3Z90tDmZllauOgs6e1RrD8Wrjh4IMaCvNNMCQKKy/
         YO6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798826642; x=1799431442;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KdNgSiXMWV/tv/Cm9ntbZG5X6/Nb1lwNyPz70sQyDe4=;
        b=chwhpNf66hZmDQ/y+TmTq+Ha8ZVuteSFatY+E1WzSNMC+PNjrcW+uq5hLpw2HIVLHJ
         rfh6hrvm7HUm6q2/gewTG95kAY86dajn3peW35l+9tbDpbeUO6RuaSWf5TYQHjCK+5dH
         eu04r2cVA/rOzut4lSDZfYpKFKp34epaQlogfQjPHjYqUrY1CRfHDMOBPK1LI1XqCNuT
         F+s1BzfDpZiqtRtVN04La4E3PPn8X2Rryes3GDbQk+oVTr8i5ujb08A6neikMtx4gugC
         /nZJPlehEn6BwZtSnsJYV4vlOBtvwpKAy4jOMJNzJtAqsB34lAqdR88dgl/hwKJd/e3c
         IywA==
X-Gm-Message-State: AB4q+uFfFZE5EWEKJB+tevgnEOkX+jynqIkHZ/q0GUeacSJfcYe2BFL5
	IlEUHC/3cB2aWd0hz4V0tqexVx4ZDFCzPew7d0Fbjzvt1yAtO8rgzorwqZ5sJfQMq+PPKqwh
X-Gm-Gg: AZFdTZcLSKuozKjKJC9VikK5MFhtgGZlwxaXkYebqiwj4kyAG3ZecTlG4y01M3w2vod
	ez7Su/e0HxgXklBoXaYre5FwiMlFzDq0JtTWsRJj6aaj8axZ8f8xfZFpqN+UlNlWIzdVoYGwxx6
	yTrhvNLAz8TkImFDHSdIa0/zmZ8/AxQBXMOI4zchpqmCM8MykOrIIjaa90la8YqXagffQGL7wCw
	j1sC5Zi4sVILss52LqLdDV0Y8yIlIY2XJJhbceNMlxAyNScD+J0PmqT6Hf0ADx+bZjrVNDJiAk0
	6wiN1cdpQhHHCdab6jmHZdH+8Ct80gAoFB6CmZ8H5qxlZGRu9g3OstmrB9GE26wNw4QzJ3AtfWr
	InUCsbns5mOjfyGiMKuZTVmnXes1TSkT5tUALdyW1kabY13sAnvIErKehViEGAy1v/tO606nOwE
	br544SKWRPPFVseRc/xQm3yAngqgS5K/XI891AWm19+u9dlNa3uChjhjeEuJLSO4KFdAXabCORs
	rfRAboTJgr4ey+YpXJRfNk4cN77zTZhFEZVPSNhKQq1CNM28JLytJtCMyrYqT/zo34GTWYpXySZ
	cfD9DDT1vh/+Zu+BpjcjWDw0/5QbEN3xVd0kDO/KSDDiijpVH6IhKAOm0mRnhFbVWIC8Mvffky2
	06GchgiVM6GrJOlv8GeNy
X-Received: by 2002:a5d:5f88:0:b0:4aa:e105:381a with SMTP id ffacd0b85a97d-4f00e1d6a2emr53500399f8f.51.1798826642318;
        Fri, 01 Jan 2027 10:04:02 -0800 (PST)
Received: from scxry (mm-173-40-215-37.mfilial.dynamic.pppoe.byfly.by. [37.215.40.173])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea99db3sm60576776f8f.45.2027.01.01.10.03.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 10:04:01 -0800 (PST)
From: Ivan Yanush <vanaanus45@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: tony.luck@intel.com,
	reinette.chatre@intel.com,
	x86@kernel.org,
	ben.horgan@arm.com,
	Dave.Martin@arm.com,
	james.morse@arm.com,
	babu.moger@amd.com,
	fustini@kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	linux-doc@vger.kernel.org
Subject: [PATCH] resctrl: Fix occupancy paths in monitoring examples
Date: Fri,  1 Jan 2027 21:03:45 +0300
Message-ID: <20270101180345.42578-1-vanaanus45@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The examples for reading LLC occupancy use mon_l3_00 in two paths,
while the L3 monitoring directories are named mon_L3_XX. Four paths
for child monitoring groups also omit the mon_data directory.
Following these examples therefore fails to find the counter files.

Use mon_data/mon_L3_XX consistently in the six affected commands.

An AI coding assistant helped identify the issue and prepare the patch,
commit message and verification script.
The paths were checked against the directory creation code and tested
using a temporary directory hierarchy. No hardware test was performed.

Fixes: 1640ae9471ae ("x86/intel_rdt/cqm: Documentation for resctrl based RDT Monitoring")
Signed-off-by: Ivan Yanush <vanaanus45@gmail.com>
---
 Documentation/filesystems/resctrl.rst | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/Documentation/filesystems/resctrl.rst b/Documentation/filesystems/resctrl.rst
index b52795e03..b1110057c 100644
--- a/Documentation/filesystems/resctrl.rst
+++ b/Documentation/filesystems/resctrl.rst
@@ -1701,7 +1701,7 @@ fetch data (data shown in bytes)
 The parent ctrl_mon group shows the aggregated data.
 ::
 
-  # cat /sys/fs/resctrl/p1/mon_data/mon_l3_00/llc_occupancy
+  # cat /sys/fs/resctrl/p1/mon_data/mon_L3_00/llc_occupancy
   31234000
 
 Example 2 (Monitor a task from its creation)
@@ -1721,7 +1721,7 @@ below is monitored from its creation.
 
 Fetch the data::
 
-  # cat /sys/fs/resctrl/p1/mon_data/mon_l3_00/llc_occupancy
+  # cat /sys/fs/resctrl/p1/mon_data/mon_L3_00/llc_occupancy
   31789000
 
 Example 3 (Monitor without CAT support or before creating CAT groups)
@@ -1749,13 +1749,13 @@ below its apparent that the tasks are mostly doing work on
 domain(socket) 0.
 ::
 
-  # cat /sys/fs/resctrl/mon_groups/m01/mon_L3_00/llc_occupancy
+  # cat /sys/fs/resctrl/mon_groups/m01/mon_data/mon_L3_00/llc_occupancy
   31234000
-  # cat /sys/fs/resctrl/mon_groups/m01/mon_L3_01/llc_occupancy
+  # cat /sys/fs/resctrl/mon_groups/m01/mon_data/mon_L3_01/llc_occupancy
   34555
-  # cat /sys/fs/resctrl/mon_groups/m02/mon_L3_00/llc_occupancy
+  # cat /sys/fs/resctrl/mon_groups/m02/mon_data/mon_L3_00/llc_occupancy
   31234000
-  # cat /sys/fs/resctrl/mon_groups/m02/mon_L3_01/llc_occupancy
+  # cat /sys/fs/resctrl/mon_groups/m02/mon_data/mon_L3_01/llc_occupancy
   32789
 
 

base-commit: 4eda883fd24d2c663211d61c23f9daa8fc8ef98f
