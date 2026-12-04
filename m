Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410972;
	b=YEwWfz6VZrMMjK2uc1ucnTPlbczVSyW6kfGSy0TzXSSdyAjOkOQVm7OCjW9dQzz2FMwu
	 pTz2buHGePws7OKh8sziJpcUTk+EAM2IK5F4HS5aR4b11Q3auS3KrgfOu2oBC5yVLlmaa
	 Dt3+d43fwnzZt6+01OVL8E/0HHkHPH5eqzeBhoY9LebCvVupXFIEMfFNvkGV3V3PvnCZ5
	 kCefL/2ZwQQLfUMlMOI1Z+IWnWy89UXb3dcn56TnlXQ7KoqbBaNAYFGtaCzK89j1Bm2G2
	 4t6RTPnygtcSSiPPmkwAhjoR6gxiW51y9L2cBJ/UcG9RJfQNnBuiAu4G9fqtvfJf5nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vFdS+0tBmPS1LZm4IT8offRmVelSVElRMTejdsnn55E=;
	b=tCtYLNUsBJEK/N3QSVg55hlHq8S7+X67slocxjk8Q4JVDoLXbKh/4GareyIHaPGpaAm/
	 XD5+7JhmDOvhDRzUMCNZqNHp+MWOBNo4OluWWN3oDaE3TnmKpKwcBxiUDppSosx8FTQ/p
	 g/Zbl9dS5YT/r9qmZhWdm39CLJQ1vggoQAOM2il3/Gw7jkPkGitw2/RFH7vV01i5ErQVf
	 VsRmdgzGTQIJhbJIQFmkK+xTecvuW+s6T+uuVYb4k1UsbSgaEOYA8XkCeF62UlLgnbUMM
	 Rpfha32o4dw0kVTVAJOTZNC0m2S1W93pIOYKJ2AY4ztOBqWtBSeq58AfWRVLKE707/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cH5B9dpw;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C4A3606A684
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 19:02:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C4A3606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cH5B9dpw
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38699cf08dfso1663321eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 11:02:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796410969; x=1797015769; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vFdS+0tBmPS1LZm4IT8offRmVelSVElRMTejdsnn55E=;
        b=cH5B9dpwvj8ICR7B47D5kEyrI/NX3MIbf2birX4Nx0EagTu2/rQBmJXtAsRyfYqO6N
         F/nzuUtAGL9Tyzu6srw3LM7pomBSk6ZcU+QK5Xx+7Gd3BP4E33swxQx2PHicWNSAZIyO
         QutS7CXGdSW1NpBrDnmNqa9HYewznju3rI0/aMVVCcrT8KBqNmPksJALIE+/59K+6JDS
         pqE7+H8LMgNoD1s1uwfzv9YjsTghB2tv/IzRZRJ4ARYEa4SRtzacbhuQNW/RSt4UdgEl
         8lCIBigygsG9HLLLRtj3/J01K/V8irRJEQzjIa+b1AtBkbiDWjyUpA4+HJ1Y+MPqOvYy
         Yg6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410969; x=1797015769;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vFdS+0tBmPS1LZm4IT8offRmVelSVElRMTejdsnn55E=;
        b=zDG31RL00LtAI9mE3zYs46Km30AKu60MKdzoPeIiZCm/60Wl9/94zLUnO/svJ7LmI4
         3hj9EKgLLezJqVOlZjv+QOeoXpqiz9rB/Of7RDCkg5R9r7w7LdjeznA10wSbHa07cIGR
         F95Jkl7PxOxsB0ptaXIGFDsCuJW/ysPENixIH/S2jiqR814iTfSF465p2m1qfCByJKwj
         anCYJt2DItambiPnwyp9GQl37utgQrgAdT+JLCvyJX5nLQNrlxDHvyCoAasc6ekUaGuK
         cjrQCP37QkX6V/Tl+z/+7NKd/koNvZwm5HV4EqO+GvqK9UQY+hhIUtNUajX4KKhMCxHo
         TiSA==
X-Forwarded-Encrypted: i=1; AL+hErEgDOdGZNi9Kz4xQ8mY4djOMT2j6KYiME/KNbYJznDXT5g7g/EXiNJCbVrw4BX+V9lRqen2bG6HElxr5Qk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEx5udIxJhkaNyZbHLODRY+V812L9TVDnOLoRT6FmReCt7JlLp1
	5+8/VvWXO1Su4hYnxF/5aQr2CsL222llMG/k7D36CHlgUcK7q//LtVzM
X-Gm-Gg: AZFdTZejMSFZk9vMk52wBK6egtHliGsh8dMtP7aJsNH1D7gAxoCtmT5JsLUEh1UPDkF
	UV3CfzqVve/V7tVV71hK5DbOZRqWAK6nE11H5vg0qHQ1RE5AvXvAWqNcu8hNEdxGsvEVQLGfPEU
	uDxpWlpOfTfDEjJxCjaCp8FTkOJ2e/Ir++uhAQ9+DSsS/g+WAay4lUBnvZK92nB3b/a8t9akh5b
	Wy0hXA/4iSKYnbYXB+UnWHGM/035+r5TVH6qH2lLPST2HHMjI5u4ZbMMmZFlutU9rYlVfHHtKbE
	Tpbyvpg3UCQ4pJ91BxmFErBGiGVAg4o5bcJve302Fm6wvxBVHYKyWl3SOD8N8DNdbmLRSRb2Duw
	306ZVl+EyslyZCFVEJAr0c/AEln496gSQiC6TAB3Bgg7X5xf0fsREvF7iu9Yf28uafww/SvLncb
	92EhjTcpaIxSOfp1Jo0RXXJI9HwYahfgyMf7Ev0CPsnRym1GbotTvmGrtJBgca1swOgi/qTrl0G
	7Kt6zi70FpzFtrx6wlfv2B5EPIIc9sbeBB+k6E7VyfhVpCsVT4kOfyG7tJNaoyODIsDBaMbvy6+
	cvVz8Ricnrll/MRXeO137yM/iz09XFccjLmA8mj9iu6B8Rhq1SBzmLligaesCRuVBrWxofRjIis
	PVL8VckYwdsPZXmL6pmieaW1MMzgd
X-Received: by 2002:a05:7300:828c:b0:369:5583:bf4c with SMTP id 5a478bee46e88-3875216e324mr2442031eec.28.1796410969307;
        Fri, 04 Dec 2026 11:02:49 -0800 (PST)
Received: from Inspiron-14-5420.. ([2402:e280:21c6:671:ac2:3b38:fcf4:51a7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm10616966eec.25.2026.12.04.11.02.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:02:49 -0800 (PST)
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
Subject: [PATCH net-next v11 4/4] Documentation/netlink/specs: tc: describe fq_pie per-flow class stats
Date: Sat,  5 Dec 2026 00:31:43 +0530
Message-Id: <20261204190143.633361-5-hemendranaik@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204190143.633361-1-hemendranaik@gmail.com>
References: <20261204190143.633361-1-hemendranaik@gmail.com>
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

Add the tc-fq-pie-cl-stats header for fq_pie per flow (class) stats in
Documentation/netlink/specs/tc.yaml with its five fields:
- prob
- delay
- deficit
- avg-dq-rate
- dq-rate-estimating

Extend the tc-fq-pie-xstats fixed header with the type discriminator
and the per-flow class_stats fields that follow the nine legacy
__u32 qdisc counters in struct tc_fq_pie_xstats.

Update the tc-pie-xstats delay, avg_dq_rate member comments to show
units as microseconds, bytes/second respectively.

Signed-off-by: Hemendra M. Naik <hemendranaik@gmail.com>
Signed-off-by: Vishal Kamath <vishy0777@gmail.com>
Signed-off-by: Mohit P. Tahiliani <tahiliani@nitk.edu.in>
---
 Documentation/netlink/specs/tc.yaml | 56 +++++++++++++++++++++++------
 1 file changed, 45 insertions(+), 11 deletions(-)

diff --git a/Documentation/netlink/specs/tc.yaml b/Documentation/netlink/specs/tc.yaml
index b6ccc645b0e3..ff71042e31c1 100644
--- a/Documentation/netlink/specs/tc.yaml
+++ b/Documentation/netlink/specs/tc.yaml
@@ -894,6 +894,31 @@ definitions:
         name: memory-limit
         type: u32
         doc: Memory limit in bytes
+  -
+    name: tc-fq-pie-cl-stats
+    type: struct
+    members:
+      -
+        name: prob
+        type: u64
+        doc: Current drop probability of the flow, scaled as an unsigned
+              64-bit fixed-point fraction over [0, U64_MAX] (class dumps only)
+      -
+        name: delay
+        type: u32
+        doc: Current queue delay of the flow in microseconds (class dumps only)
+      -
+        name: deficit
+        type: s32
+        doc: Number of remaining byte credits (class dumps only)
+      -
+        name: avg-dq-rate
+        type: u32
+        doc: Current average dq_rate in bytes/second (class dumps only)
+      -
+        name: dq-rate-estimating
+        type: u32
+        doc: Is avg-dq-rate being calculated? (class dumps only)
   -
     name: tc-fq-pie-xstats
     type: struct
@@ -901,39 +926,48 @@ definitions:
       -
         name: packets-in
         type: u32
-        doc: Total number of packets enqueued
+        doc: Total number of packets enqueued (qdisc dumps only)
       -
         name: dropped
         type: u32
-        doc: Packets dropped due to fq_pie_action
+        doc: Packets dropped due to fq_pie_action (qdisc dumps only)
       -
         name: overlimit
         type: u32
-        doc: Dropped due to lack of space in queue
+        doc: Dropped due to lack of space in queue (qdisc dumps only)
       -
         name: overmemory
         type: u32
-        doc: Dropped due to lack of memory in queue
+        doc: Dropped due to lack of memory in queue (qdisc dumps only)
       -
         name: ecn-mark
         type: u32
-        doc: Packets marked with ECN
+        doc: Packets marked with ECN (qdisc dumps only)
       -
         name: new-flow-count
         type: u32
-        doc: Count of new flows created by packets
+        doc: Count of new flows created by packets (qdisc dumps only)
       -
         name: new-flows-len
         type: u32
-        doc: Count of flows in new list
+        doc: Count of flows in new list (qdisc dumps only)
       -
         name: old-flows-len
         type: u32
-        doc: Count of flows in old list
+        doc: Count of flows in old list (qdisc dumps only)
       -
         name: memory-usage
         type: u32
-        doc: Total memory across all queues
+        doc: Total memory across all queues (qdisc dumps only)
+      -
+        name: type
+        type: u32
+        doc: TCA_FQ_PIE_XSTATS_QDISC (0) or TCA_FQ_PIE_XSTATS_CLASS (1)
+      -
+        name: class-stats
+        type: binary
+        struct: tc-fq-pie-cl-stats
+        doc: Class statistics of a particular flow (invoked via tc class show)
   -
     name: tc-fq-qd-stats
     type: struct
@@ -1032,11 +1066,11 @@ definitions:
       -
         name: delay
         type: u32
-        doc: Current delay in ms
+        doc: Current delay in microseconds
       -
         name: avg-dq-rate
         type: u32
-        doc: Current average dq rate in bits/pie-time
+        doc: Current average dq rate in bytes/second
       -
         name: dq-rate-estimating
         type: u32
-- 
2.34.1

