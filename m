Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199236;
	b=n8YdmZaD8a3zIS2LsKiullt/ZqsHuuCVgZueRxJPK7ZHDrC+M3MONmjvh81nZBZB6+Al
	 l+STrQvkmAViea8WT0lusBAu8qrHSwZeO5Xs1nEaDSBHrLHMQqDvvD/q2Kk5zoULs7oAD
	 st2JFz1rKIVwPtbQi/isNOa1VqOPujyhH/xmUl5K9D7/5BxTcVw+V4czMBTRr/2AVTZp8
	 tml8PEPtdY93sjhDc4VMsr3sXABHWhZk3kdU9Ia5ubRapSIm0xGGpugPjm3d99gXmJNJj
	 EVtzrXZI1bMaMxwAwIBpAlgjbc2IQhZWnBuW7WwT/eoozap8CZ69UEHqqkEpzJZmK9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/bUXWF/Eq9CiLDv4ZoWik36VIHsWYJNVsaEA5xG2PmI=;
	b=W5uD/7Hq5JV1mxUjdisQq5GKbhnCkVHfFmWqmeKt/qHBQqXqIg1SmLHeCcUFo3XKC9ud
	 xLBPmHP5l/dM3S76dR7E950E2wdALL7kZQacCDiAj5QLbZDT/tCVlRuLF2f5E//rXRuP7
	 jYW7SIeuH6Aa4mLgm5ZRta2UKQ2mLkLCiD0w6ddzv7JxjPxUMvA4e3gktoHWWtxxnEx/5
	 ay09f9m5M4DYl4A6g0x6LE72wwdJpqXlkvtxqkGzA4jRT/EPs5wZkoPAyRBQ8WAKkJeX2
	 CQaz4lAp8RLVJ/yjIik9d9jwolpDGjesTYmsWB5OuYplhjb0fmzvVnu6ndQNhQLmhww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wfj5hH0r;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AFEF606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:13:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AFEF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wfj5hH0r
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so1916538a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 00:13:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796199235; x=1796804035; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/bUXWF/Eq9CiLDv4ZoWik36VIHsWYJNVsaEA5xG2PmI=;
        b=wfj5hH0rICcLV81Pu51at03kzqEzoHPBvWPpH5dJnOgLT2gB4Y91SFpdJLaTEh5L2P
         zwxW9wLKGb7x443rstIRupJeVlV3aEGztCOc7Y/eSkzgZCL+IAnTeXroeV2rTmcYT9gw
         3Wie8qTidPnBlAdD7lWgjXYoNjc8+YkG3WW5wGRVL9cPIaR3XXWj/JmoGRPpxdsKyBvT
         8HBgxjN4k7bCDRtJFNsxURP45whGyeKoCbK6oNbACVgWZ/I9V3DbUkyOO4fGZfgSQoGE
         qePOEBr10LM+GCAnB8bg/SPwGDRlhe1RWGgaFkYHAWSodZd4VH4s+9l6PHuO3pnSzmhK
         mKOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199235; x=1796804035;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/bUXWF/Eq9CiLDv4ZoWik36VIHsWYJNVsaEA5xG2PmI=;
        b=eRMeOgIZSGLcczMaT5MsGPgGXBXOW0v2a1FdQc7w8u9T2Lql4GstDhcKORLZ1+NqER
         IWLJ4QbtaVxG5iaNv+gB+xKRwH5zDX3aPnl4McbV7IqtTJxGOCM+rNQVGXA2tOjIQMAP
         5RwPZeewa1JrtBqsfq6uyq2foxwNFpSqdVqzqAGCRMkcazWaE1DWL0koaCjQBnJilumj
         TBG8UdTITHYwQlmxGsnXuEE5BVjgiDHxCmItK2mjYzJDTzVH5D3VYHjCKoO63Sx3EkPk
         Kf28mxfyHTavUPMvgz0Bw9nvvGv1tHaiYJx3xGuDHMR0KgEq5sbSnmWYtZiuXkna3kMi
         ZxRw==
X-Forwarded-Encrypted: i=1; AL+hErGc2+WHnqXq/FDDAPv8mhn5UCtkh4OY7/Au1W3n3v9pRtPyFJK14imAZ6SQCtRHuATwIu1SjGoVCkxRFYI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+q2q4eUzWRFTyYyQhZZwZuiwfkzoBLZvsjb1gln5ntotk8kZDR
	Hzu77+1irJgKAl2QgYhwJNcSUOVz81PQmcayd5BPwul8wuQvTU8cEg3m
X-Gm-Gg: AZFdTZc5mKZKq4xSDJQqy5GZ+71DirTljjNEr9do+w74UO1qOFy/hmFu3SI+KXCITUv
	Q+vw2u6ETX8yDhBNE/Evywj4ZFlPDbmdf6W0V19X/j19l4zAktNg1SlqKvrRbVz54RmzNyEVXUm
	Qg5TydEc0Cpwye27ZRLtkPMDG0eixjfPHwPQd37jWHnd1iBxh8GTBceYkAEVU64atbc4JNrUO5f
	YykY575svVTpP2rInnE8kv47Xmxy1enDvARGjBgIr7Bicl6hSDQAhtbiNmoowM7fHSzHxQxUyPw
	6zoP/v1XlwPT8VhmVtNXT+HlzhAwdUMBJEqnkTISEyDNNq1izaapC5G8YkcjrgMnjMWCxSmgs1t
	My1tQKljgHxrjDKgI7Bpmafosd2CUY0YcahWEWMR2HgMqK+cF+xsZmL+Imgmx4GcjONZyVjEKze
	RWbfBYcY95EfPz+guUeD0oihYWwxdMiIBPqw8kzaOW3qHZWQGncf1TX1zkXQXXn3UrvjJAod3Hw
	1PuzOA6e8JCmpWkjt0Rulu/vFH8tQBDBdbWSGTlco29C6m2f/jeThWjowxR6PFmfTie0oCQosZW
	Q3FOkxQMBr4XSOCZ+9MDReBNqHV/dF7aLYHwm33A48Us80XNRfqWfou1kws/qmAY5yO8SMspIj6
	RScMP7zMC9oynFkw3zRnQh+s3/bsKvMXfITQgOSVlFCCINxxDiPlg2APr18Tdc9N27nnYxrXmMJ
	bzPVOjSnQHJc/gfLjvqgYbeFBpYt5NCqF6w/4=
X-Received: by 2002:a17:90b:2416:b0:3b4:c66c:ba01 with SMTP id 98e67ed59e1d1-3b4c66ce8f8mr20376204a91.50.1796199235330;
        Wed, 02 Dec 2026 00:13:55 -0800 (PST)
Received: from localhost.localdomain (c-67-170-60-64.hsd1.wa.comcast.net. [67.170.60.64])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5210be133sm29956405a91.11.2026.12.02.00.13.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:13:54 -0800 (PST)
From: Gabriel Changamire <gaberashawn@gmail.com>
To: Kees Cook <kees@kernel.org>
Cc: Andy Lutomirski <luto@amacapital.net>,
	Will Drewry <wad@chromium.org>,
	Shuah Khan <shuah@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gabriel Changamire <gaberashawn@gmail.com>
Subject: [PATCH 0/2] seccomp: document and test Seccomp_filters in /proc/PID/status
Date: Wed,  2 Dec 2026 08:13:41 +0000
Message-ID: <20261202081343.9325-1-gaberashawn@gmail.com>
X-Mailer: git-send-email 2.47.3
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

Since v5.9, /proc/PID/status has reported the number of seccomp filters
attached to a task in a Seccomp_filters line. The field is missing from
Documentation/filesystems/proc.rst, and the seccomp selftests never
read /proc/PID/status, so neither the mode nor the filter count shown
there is tested.

Patch 1 documents the field. Patch 2 adds selftests covering the filter
count as filters are attached, its inheritance across fork(), and its
propagation to sibling threads with SECCOMP_FILTER_FLAG_TSYNC.

Kees, if it is convenient for you to take both through the seccomp
tree, that keeps them together; otherwise patch 1 can go through the
documentation tree on its own.

Testing: the new tests pass on a 6.12 kernel both from a process with no
seccomp filter and from inside a container whose runtime already applies
one, which is why the counts are checked against a baseline. I also
changed each expected value to a wrong one to confirm that every test
fails as it should. proc.rst parses with no new docutils warnings.

Gabriel Changamire (2):
  docs: proc: document Seccomp_filters in /proc/PID/status
  selftests/seccomp: test filter reporting in /proc/PID/status

 Documentation/filesystems/proc.rst            |   2 +
 tools/testing/selftests/seccomp/seccomp_bpf.c | 178 ++++++++++++++++++
 2 files changed, 180 insertions(+)

-- 
2.47.3

