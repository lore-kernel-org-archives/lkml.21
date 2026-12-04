Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410924;
	b=cc/I62QWTadP2p1c3WM9ouaqJdqACotiS9OKrnGGZbCZFndeJBqurMOc7s+INz1qACc5
	 nnxd85JBQrO1q/0Oshg9H7LUlfgqnc9L67uQsdTAJj4ml9aO4sp2bNjrOz6mICQ19SHTH
	 Rlb+fxPiAcYJstJKVqn+IDHHFvO/C01Js8aY2nZaPMUWAflPGwmTu5ZppQs74UX+5S/7f
	 FKpKMMjFh2+Quj4cX0Kod9Ag/7Gjy9P6nYqdM3IF0W0w+SQ5DxYCHI3+IJ+5nHWIspRtl
	 nUEZ+vVVhxdK1Jrh4dY/V6bHfamHmEVrn3TLmEGj1JG3dytrUlvvNY90Han3CUWXyxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LhjFhFm0wW3YjpZbenbUJC9RmZ1qbwZuxCgEk/PyaOg=;
	b=0+kSitfWNEkJ/WkUIhPNMx/RzIR9deNmArDznAlTSx11OMlATeksswFy2I9kBaEP6Ujr
	 JUUqeeXDy6om9SEtAY+M5RgI3Y1H/EQ5PwrnOaG5Z6v3DG2n6+cIkqUi244ltW9SRmYFW
	 IsP+JbtPnLDR8wAkwaxkopr+T1hIdg7D8u0Cpc5xQxiygDROfzOQYCgQPDGIppR1jZsbv
	 W8W5akZM4Nlbk5M+bqLQb2H4ipe7X8wl0kjVDs9ReFR0CLsVLuziDFRTqGQEMXSSTgcH6
	 UIVz90PA5enx7iD7EjfZcF91t1deMJ/gy5qnt2bT2Q1pK2Kkk213ErpX+Xmd9th6Wxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UOM70mtS;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5649606A335
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 19:02:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5649606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UOM70mtS
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38692f62b22so2560322eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 11:02:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796410922; x=1797015722; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LhjFhFm0wW3YjpZbenbUJC9RmZ1qbwZuxCgEk/PyaOg=;
        b=UOM70mtSvs8NMdO48mcNnbOdKJ8x46uWib/Yy2+qjT6Vay0fwHALQBgKsqkTvuTjWA
         JSV1zb1Si2mVgDKccuJW4YMYZBC2JFPQs7XsyIQWmOKkUx8SkTzwokrVw1CAiOxFiclA
         1e+z5RKFFHC8V3i5NqauQXrndPHCLLFhDigTwH2weYbiRTwKiA70XX4ndvTlJRRq8tfp
         4K+ea66P8hNc8boPhCQYBMFKfdfKcHmcgjLi0Ym4O2myoxwZH/CoECIMlzSG/WQuKp5u
         GsmUVJUiU7UGKYW3iGFaOM8cTHNYx//jVB4QFI1bsE50pEED86TQMm6B8428qs+R+elr
         IL6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410922; x=1797015722;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LhjFhFm0wW3YjpZbenbUJC9RmZ1qbwZuxCgEk/PyaOg=;
        b=fTvQQQ3+zLTBN63lsJx7U4I7ODtJmCGrmOdWRGLckPfYTF6sMMN648uE/TGVPPCRSy
         rNYcBAvG0HPcktAEBmHQsV0Vt7FCQ9YCZYfqLAqDZ11fA6p4Ynv6q/IpQfJnAykZX/qB
         419Pn0CAnDn3qDWC6DD2THhkA4k0I1bOcvA/t7BSIpK8zheQZX7X0dmpyWezLinhSP3K
         pYSGO1YFBjrIoBRr+ZZ7q1wK8qH4PJQiiAmJ4YTf61khdJxKLviNMMsl79JaAg6Ze1X0
         O8cko6kBBitBSjZ5DbH66rUwqVVy/e87LK7EcCsMf21vG23iX9f1rUYu0pGcHpNv8HHK
         7zew==
X-Forwarded-Encrypted: i=1; AL+hErGdmjMqguYb7pL9l5ezRzFuRJuVFrGWApyj4wcDExxqICxg6tFrjPYV9QCvO5S/4Y83lorXBgE4cNs5LtE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvivFPM8SXwSI7mDEb/4d6n9nU1IJ/TrpaJgSpa+DUO6CH/JDE
	BKPL/WsEfD0LshOsI4GSEH+pyMK8pC5acXC5wHCeKmeUwmZr/dPv7joK
X-Gm-Gg: AZFdTZdX7qjYPu5Kf5UZOvRZ7kFOdcyUskO6egqiNfnP1b+6kLLi/lNJmMy2CX86kbz
	/KY7DpyldQqk8kQ5P76nXekwSG5k1MS7WUfAWFJHg8YE+hl3GgKCsJRcAjNqEK4VOTyo4KcLIkJ
	mg4cjTo/VC96oqLwO8pcL7u1LAxututGuGNpUpQwCW61Lpom7ZcSCJHeCEcvZltgLCoL4czGIN5
	bRLFSJFSYxRd8WX8wzALVgKxxOHK4IMBwwD+zJLZunnn22fEQEpH+oDB53Hm4+x1yLO4UFh1Nm6
	wzf6e5TkO4WHVFvJaT/Lj+IpTjQAKShRD//O+NzuC7reWkR+iITkoQPnDbHTPbB1rLu5+fyyc27
	OkNKCrssWsp4aaTOQ8hy4Z2Vjw5eVQpSMuMZnNA4Sg151uCKh4l623exlnyVuu1IcW5F4esDNX8
	x5iIuPOYDsCfs3AR9JJ5CgYDO2elaiYA032q9oi2E+7WRd3AEjxBnfUIUiUdoeLoLDmhe5m+JA0
	xYpTtF06gxAD8mmmBu1NkwmGIAQih3lV1Hj18ZJyThH9SzjzqXPgPQhiEWRB1RyPs5uE8C0W3yo
	Fcj6qZqsOkp9XoV3v7QGmAcmbO5sti2Qk/O8k76RjbNjM1ROKcofvYOKkKxK8EjwUMk8nT2BBOg
	OASGf1c+BQHMQ+McUPytwEuxoewcPrwoIlIlL83/AVpv4FxPW8Q==
X-Received: by 2002:a05:7301:d594:b0:387:55b4:75f8 with SMTP id 5a478bee46e88-38755b4776fmr1968896eec.39.1796410921779;
        Fri, 04 Dec 2026 11:02:01 -0800 (PST)
Received: from Inspiron-14-5420.. ([2402:e280:21c6:671:ac2:3b38:fcf4:51a7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm10616966eec.25.2026.12.04.11.01.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:02:01 -0800 (PST)
From: "Hemendra M. Naik" <hemendranaik@gmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	jiri@resnulli.us,
	jhs@mojatatu.com,
	shuah@kernel.org,
	donald.hunter@gmail.com,
	ast@fiberby.net,
	toke@redhat.com,
	liuhangbin@kylinos.cn,
	j.koeppeler@tu-berlin.de,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	vishy0777@gmail.com,
	tahiliani@nitk.edu.in,
	"Hemendra M. Naik" <hemendranaik@gmail.com>
Subject: [PATCH net-next v11 0/4] net/sched: sch_fq_pie: add per-flow class statistics
Date: Sat,  5 Dec 2026 00:31:39 +0530
Message-Id: <20261204190143.633361-1-hemendranaik@gmail.com>
X-Mailer: git-send-email 2.34.1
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

FQ-PIE runs an independent PIE controller per flow but exposes no
per-flow statistics. This series wires up fq_pie_class_ops to expose
per-flow AQM state (prob, delay, deficit, avg_dq_rate) via
'tc -s class show', following a similar pattern as FQ-CoDel.

This patch series is accompanied by a companion iproute2 patch series that
will be posted on net-next as well.

Both the kernel and iproute2 patches can also be found in GitHub:
- https://github.com/H-N41K/linux-net-next/tree/fq_pie_class_stats/
- https://github.com/H-N41K/iproute2-next/tree/fq_pie_class_stats

---
Changelog:

v11:
- Addressed Sashiko review comments:
  - Made use of WRITE_ONCE() macro on per-flow variables: deficit, qlen, backlog, vars.accu_prob
  - Updated tc-pie-xstats doc strings in tc.yaml
  - Updated the commit messages in patches 1/4 and 4/4

v10: https://lore.kernel.org/netdev/20261109071017.438478-1-hemendranaik@gmail.com/
- Update Documentation/netlink/specs/tc.yaml for fq_pie

v9: https://lore.kernel.org/netdev/20260928043358.6866-1-hemendranaik@gmail.com/
- Add a blank line between structs in commit 1/3.

v8: https://lore.kernel.org/netdev/20260922205924.32173-1-hemendranaik@gmail.com/
- No code changes since v7.
- Reword commit message to reflect usage of div_u64().

v7: https://lore.kernel.org/netdev/20260919060125.38063-1-hemendranaik@gmail.com/
- No code changes since v6.
- Rebased over the latest net-next tree and re-submitted patch.

v6: https://lore.kernel.org/netdev/20260917204225.275251-1-hemendranaik@gmail.com/
- Address Sashiko review comments:
  - Revert the fq_pie flows range to [1..65536]. 
  - Also drop the accompanying selftest 83be change.
  - Compute the per-flow delay with div_u64() on the full 64-bit
    nanosecond value.
  - Widen avg_dq_rate to u64 before scaling it by PSCHED_TICKS_PER_SEC.
  - Document the 36 to 64 byte xstats growth in the patch 1 commit message.
  - Fix selftest 83c0. The ping payload exceeded the TBF burst so no
    packet ever reached fq_pie, and the missing -W left the run waiting
    out ping's default timeout.

v5: https://lore.kernel.org/netdev/20260902035231.81866-1-hemendranaik@gmail.com/
- Addressed Sashiko review comments:
 - Omitted .tcf_block / .bind_tcf / .unbind_tcf from cl_ops (statistics
   only being exported; filter attach to fq_pie is now disabled).
 - Dropped empty tc_fq_pie_xqd_stats placeholder; class_stats is a direct
   struct member.
 - Limited flows to [1..65535] so per-flow class handles fit in a 16-bit
   TC minor.
 - Rewrote selftest 83c0 with TBF + fq_pie, ping traffic, and
   matchCount 1 on per-flow stats output.
 - Updated selftest 83be for the new flows limit.
 - Dropped the tools/include UAPI mirror changes from patch 3/3.

v4: https://lore.kernel.org/netdev/20260727164056.106203-1-hemendranaik@gmail.com/
- Fixed unaligned commit message; moved typo fixes to another patch.

v3: https://lore.kernel.org/netdev/20260630183702.170798-1-hemendranaik@gmail.com/
- No changes since v2.
- Resent after the previous submission was deferred due to the
  net-next tree closing during review.
- Updated corresponding iproute2 patch in response to review comments;
  kernel patches unchanged.

v2: https://lore.kernel.org/netdev/20260614125000.6058-1-hemendranaik@gmail.com/
- Addressed ABI backward compatibility issue for tc_fq_pie_xstats.

v1: https://lore.kernel.org/netdev/20260531125314.22492-1-hemendranaik@gmail.com/
- Initial submission

Hemendra M. Naik (4):
  net/sched: sch_fq_pie: add per-flow statistics via class ops
  selftests: tc-testing: add fq_pie per-flow class stats test
  net/sched: pie: correct tc_pie_xstats field documentation
  Documentation/netlink/specs: tc: describe fq_pie per-flow class stats

 Documentation/netlink/specs/tc.yaml           | 32 +++++++
 include/uapi/linux/pkt_sched.h                | 21 ++++-
 net/sched/sch_fq_pie.c                        | 88 ++++++++++++++++++-
 .../tc-testing/tc-tests/qdiscs/fq_pie.json    | 27 ++++++
 4 files changed, 165 insertions(+), 3 deletions(-)

-- 
2.34.1

