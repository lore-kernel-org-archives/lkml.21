Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798107326;
	b=GGtl5dYBhfFqobe60DukOa6Vob4NQeP9DMbJVfrWfJkm56hQMDlCxCXrvucsNyA1a1eE
	 Enjl4Nvmgs572jSMrYodZhMV71WGZE+qSEruK2bq5nvH1yBGJHSu8O5oDoxL3bHgRLL03
	 4JHISeANY9XocL2nSVYyRqn/pjCt4kML0AsKuA0WM7YBJwcR6ltnBRQI/g/rTdNc4Ci4x
	 CFR3Sh/mfE0TXSR3aIf+T0mBc6LR8R1K6nnriCxmxzo5d8689lWKdTfE83wGlyNQhEsDI
	 TtOUwKyntrRSO1JaNgPt5aMmSvsOdq1E0mCK2m0Lw9tI6QGR2jdrlWNxER5czS7fcIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798107326;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=rhgWctQ6H0z0e12XuMtgWc4a458YdhWkQ2ZffG3sCVs=;
	b=iIB+TeIAE5s0Y0sCNX1oQ4cueHSRGcOCerNWvC414DZAD+xeR/fhqtdrrRZms0Omtf/M
	 it03X3NUvpufV2qkciH3d/hrOijOiMlObaTi+9IB9UL2jqXn2cQCBdKGy0vEwRiIf51Ng
	 Bi7Hvyww6MoNB1mst4Rh9FLO9b0JJbCafiEFzGH3jmGbVGWEaKoaVQF5mDhE7Ut47qk1h
	 bsYc63BYuJ1rqkRxsNc0p8lMm9svXIiFXTwPJJWRQxHcV+JebtJzP4xU8hbUoO7CABR9j
	 RAgLDi/L+tyPwx6bYFHq6/Tl5LQDDbEc8XoveLVSQDIY6LBkjrITJI6ZuaipNb7BADw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ud7ZwVcF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="hlTfIV/F";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77A37606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:15:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77A37606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ud7ZwVcF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hlTfIV/F
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93cTw2756051
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:15:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=rhgWctQ6H0z0e12XuMtgWc4a458YdhWkQ2Z
	ffG3sCVs=; b=Ud7ZwVcFvemf5LJptqDoxJBSEszj3NU+rclrjCkt+Lv4+gFBi6A
	C4LWrGpBgMQRRjwaNhF3MkjJY8eoxHSvWYio074WEtHV2c7cJGDpUrD8MfDZnRI8
	G++ilLlNjWuU/ykVyvSNcWom0lzPQ8Lu5Nb0hKQvT5uQpsZDb4fA1XDym/zy0WjY
	cCwyWnZFmuA5LnE7ohB5eJLPWXAV0FReTRhfaIQmksLPv9LFfug8jM/vRs/leApv
	McdQeulH2yVw83IjkakmhOW2g3z+NgYNEeDbOoSpUY0/YkZgXujVzL2En9T8BAsm
	rtTatElBg9kgc9TUF0IQ43JviIVNzg/Ocaw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrnw723es-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:15:24 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f4d184de76so24770295ad.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:15:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798107323; x=1798712123; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rhgWctQ6H0z0e12XuMtgWc4a458YdhWkQ2ZffG3sCVs=;
        b=hlTfIV/FP683Fy3BQr3BJKlS0tnp7ML5ziF7P12t/fWuH121Q/b9MWXGVOEZoiD5GP
         pbeItyhVI/wTqgQd9OOuPorLf0rCoAphjS0gPxPQQ5yx+LtPj01UUcy6iDWPFZgD/m6t
         orERGz9L6DCanp/wt34p/8dfxbXZkYLfOFvPlmGvNR3hpj5BbEjiVZ5dIZjI2pV+It3q
         +nrK+cfJZ+Q4y5r1tYaOk6/XU5YHov+vUJghXXDpWT7YDFvTvZu1uZCLWkW5sBJWRH8b
         Ifqi51w3TXM7oL6LbfihfKNjqYzEZzesM4uyGIRE862k1Sl3MOEFP981bepfuIndxZUl
         lZ9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798107323; x=1798712123;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rhgWctQ6H0z0e12XuMtgWc4a458YdhWkQ2ZffG3sCVs=;
        b=nnA9gFimJqcwSsQAErvrLjJJOgactqEyy4IGWXII/O5hljJDZui8SWZmIWo1gijoSN
         i0chZbn52uL/FIw2zgWPO07NwwPy2OuChpjLXNZbr5NsVkvZt/eGhVmttFpKTyy9zhf4
         3dt6rdFOuesyCBn4NGI7MxXhUgdkKvI3JOwM5d+YIDqlcI9KBrIZVhyh6J40e5kSFQYt
         B5TH0JCeSHeveiyoZvPWAPEG57ddMck5mpQhXXg0Gv5HRLYxIXOm0GQvhKDcf+NR9sOB
         On0bq/7iIN42R/A6otzeiwWkcDR234zfsX4huRRXPN/Kc/2yjrLWd1YfdRR3VJCfmf9p
         TUXw==
X-Forwarded-Encrypted: i=1; AL+hErGTqWlP/ozBytOTOSJ4qHDjqvD8s2rgkGJ6eMAjhotByXkAoCiXAb4sopI80XnSBDyRbIWPrnvRLTLjANA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHC30uMb4LuW/lSp7AJritB2sfzHQh44VhwwaAbG9KMX9jWOAHy
	S9PEBYW2OD9SvknevO2i0HTK35MevsnJOHm0RudjVPbSxfuVnytuz1IaCOIz1/va4N3v4+a//eR
	MbIbMi1xtbngZTpB+RpJNYHFK/HxmdxTh/rzy+6KEgjIqcsoJAqoZ9bizlrC4+p9o5zk=
X-Gm-Gg: AZFdTZcoNekGZhlTyBBxDjkNQ4S/la5BHMJXzyPAtvBE42RQfYLJVS1Q+FgLoFflq+v
	pvZU06LZ45o58UX5tGu6R9lXwUvzA38yc02/0xxoy00SAhFxR8rMX0KxJJopnl/dHEkkW3Ajm/k
	o0AMTQHbOgD6OiybPm9wU7RcXrR86XSJIc5xvh4B/QAalYx+kZ6qGRIdHdmjLJc5eNhiv4KldRB
	rnVGtLAlDjMrMAEtYK8H2jjXXhCwDHTXW0SVFLHN37L7wl9AEz7Em3ayVomyRwhwU0vomQFroMs
	63cbqC+n3m/RRApCG3PmdwE7qRVkE0nUrebb1ID309KzqVj01Jajr7/PopNxGxKqQQc61n/e26z
	aYBqVfjC1qiWpn4pkM//4oMkXKjw88S1BQk+IucJ5kEV1NaXrbL/w9iFXWJEr6+7bMtA2b/XDEX
	a6Lno=
X-Received: by 2002:a17:902:db07:b0:2f7:2f2e:4280 with SMTP id d9443c01a7336-2f7723d8ff1mr66079985ad.56.1798107323113;
        Thu, 24 Dec 2026 02:15:23 -0800 (PST)
X-Received: by 2002:a17:902:db07:b0:2f7:2f2e:4280 with SMTP id d9443c01a7336-2f7723d8ff1mr66079725ad.56.1798107322571;
        Thu, 24 Dec 2026 02:15:22 -0800 (PST)
Received: from le-cd01-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a0f80c0asm105993755ad.49.2026.12.24.02.15.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:15:22 -0800 (PST)
From: Xin Liu <xin.liu@oss.qualcomm.com>
To: sudeep.holla@kernel.org, cristian.marussi@arm.com
Cc: arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rt-devel@lists.linux.dev, bigeasy@linutronix.de,
        rostedt@goodmis.org, clrkwllms@kernel.org, jenswi@kernel.org,
        sumit.garg@oss.qualcomm.com, justin.chen@broadcom.com,
        tingwei.zhang@oss.qualcomm.com, jie.gan@oss.qualcomm.com,
        linux-kernel@vger.kernel.org
Subject: [RFC PATCH 0/3] firmware: arm: scmi: Fix Raw mode channel lock release on PREEMPT_RT
Date: Thu, 24 Dec 2026 18:15:05 +0800
Message-ID: <20261224101510.787235-1-xin.liu@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-GUID: EO_GHn09xYOmAFujl4z-QcudS8n4GxES
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA0MCBTYWx0ZWRfX696NmzqqRsDc
 UKt1EDxsQ5oqnfHwU3vXNzRQOfJwvl0XuYwH/OSr7lZtWrZ6wgeZ9gHtlvOWNvZdM+pBdlke5Xn
 i6Mv6InVXNcj7C607lYGuc5/tkMC0JlHWsFCa6goMRDE35LT81xEMs1zOmVbhPHC6U0cLsLlo3W
 If9B/8LkO/eDiyoKbqz7pVNSI9JKklHB4lUWvD1u7QNRjPtat7xEEAIpBaI5g2WWkLyTeoBOdE6
 eOadvezolB2NIAbIjkT+OOJIkWV4rUv5Rd708FAVATyvgkO70Yi9W8p2OQmvKIGkMmxXKn5FUol
 YE1ko+aftV/4++vwaMvEkvYLJ0VCDg3bSi2I/8ag6OjF4SDu84BwF3woCFuLP5x51YS0b+KmVfn
 IRizidC387265Tzyi1apcSzVBxY4MQ1N813TcdgLIklZ0XYrqFN/tF/MUSoKvtO4Nkx+qfLlnEe
 0O0dVYcJYL7YBuf6M/g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA0MCBTYWx0ZWRfX6iibt9uuhqfv
 fezjaxdi1WZwup7Opfou6DshTQgksU4qn9IW0hCb0AuPL64pG+5e1jCEtzwdM8/jQK77t1SyYPV
 KYCDd3cIL08wXbzWYQVje9u0Ok5aPJ0=
X-Proofpoint-ORIG-GUID: EO_GHn09xYOmAFujl4z-QcudS8n4GxES
X-Authority-Analysis: v=2.4 cv=dNQzC+Zb c=1 sm=1 tr=0 ts=6b2cf0bc cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=Rrgid8c2OMFFLz05GL4A:9
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240040

The mailbox, OP-TEE and (non-atomic) SMC transports all take a channel
lock in .send_message() and release it in .mark_txdone(), and all use a
mutex for it. That is fine on the regular path, where both calls are made
by the task doing the transfer. SCMI Raw mode, however, calls
.mark_txdone() from its deferred worker, scmi_xfer_raw_worker(), so the
mutex is released by a task that does not own it.

On PREEMPT_RT this is a real hang: when one task writes two Raw messages
back to back, before the worker has released the lock taken for the
first one, the second .send_message() blocks on an rtmutex that the same
task still owns, the rtmutex code prints "rtmutex deadlock detected" and
the task never returns. On a Qualcomm Hamoa (x1e80100) board with the
mailbox transport (CONFIG_ARM_SCMI_RAW_MODE_SUPPORT_COEX=y) two BASE
PROTOCOL_VERSION commands written back to back from one task are enough:

  ( exec 3<>/sys/kernel/debug/scmi/0/raw/message
    printf '\000\100\000\000' >&3; printf '\000\100\004\000' >&3 ) &

The subshell is left in rt_mutex_schedule with the WARN shown in patch 1.
The commands never read the replies, so after a few runs Raw mode also
logs "RAW[0] - Buffers exhausted. Dropping report."; that is expected and
unrelated.

Without PREEMPT_RT the same sequence does not hang, but the release by
the worker is still wrong, and CONFIG_DEBUG_MUTEXES reports it (also
shown in patch 1).

This series takes the smallest route: one patch per transport, replacing
the mutex with a binary semaphore, which may be released from another
context. The cost is that the lock is no longer tracked by lockdep and
gets no priority inheritance on PREEMPT_RT; on the Raw path the lock is
not released by its owner anyway, so PI could not work there. The PCC and
virtio transports hold no lock across .send_message() and .mark_txdone()
and are not affected.

This is sent as RFC because the root cause is arguably in Raw mode: its
.mark_txdone() call from another task breaks an assumption that three
transports make. An alternative would be to keep send, wait and
.mark_txdone() of a Raw transfer in the same task (for instance by moving
the send into the worker), which would leave the transports alone but
changes how Raw mode reports send errors. Feedback on which way is
preferred is welcome; I can respin either way.

Tested on a Qualcomm Hamoa IoT EVK with the mailbox transport and Raw
mode with COEX, on PREEMPT_RT unless noted:
- next-20261221 without this series: the two writes above hang at the
  first try ("rtmutex deadlock detected", trace in patch 1, untainted
  kernel);
- next-20261221 with this series: the two writes 20 times in a row
  complete, nothing left blocked, no WARN; SCMI cpufreq keeps working;
- next-20261221 without PREEMPT_RT, CONFIG_DEBUG_MUTEXES=y: without this
  series the two writes 20 times do not hang, but the first release in
  mailbox_mark_txdone() from scmi_xfer_raw_worker() triggers
  DEBUG_LOCKS_WARN_ON(__owner_task(owner) != get_current()); with this
  series there is no warning;
- the same three changes on a v7.0 based PREEMPT_RT kernel (before the
  arm/ directory move): without them the two writes hang on 5 out of 5
  boots, and a loop that opens, writes, reads and closes the Raw message
  file per message hits it within its first 100 messages; with them the
  two writes 20 times, the loop for 10000 and 100000 messages, and 200
  bursts of four vendor protocol messages after each of three boots
  complete, cpufreq and the downstream memlat devfreq driver keep
  working, and a 2 minute cyclictest run under CPU and GPU load that sets
  a DDR floor through Raw mode passes.

Build tested on next-20261221: arm64, W=1, mailbox, SMC with atomic mode
off, OP-TEE as a module. Not tested on OP-TEE or SMC hardware.

Xin Liu (3):
  firmware: arm: scmi: mailbox: Use a semaphore for chan_lock
  firmware: arm: scmi: optee: Use a semaphore for the channel lock
  firmware: arm: scmi: smc: Use a semaphore for shmem_lock

 drivers/firmware/arm/scmi/transports/mailbox.c | 16 ++++++++++------
 drivers/firmware/arm/scmi/transports/optee.c   | 16 ++++++++++------
 drivers/firmware/arm/scmi/transports/smc.c     | 15 +++++++++------
 3 files changed, 29 insertions(+), 18 deletions(-)


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.43.0

