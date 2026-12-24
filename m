Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798110915;
	b=ETX/9EynXnv6pSDlzNI+t7GHhM8oVIuZz1e1he/agY5gHCoGv5N5zyREnBnIJKnONx4J
	 f27ujt57TUO5T4KWIK2bKgH6eLzUSfkxESlhqhehjSDW1z2X5k+GfHguVyaeFSMHNRgBQ
	 jaWYoUj6E+kjgPDDamYuFWFlVCrhAI/PSQs+NlRTDP3LICvtZ17rlpOHd3ZmHUX+1Sdyl
	 +k+sfxhsTx66UywFr+UajVOSPX8edYGYUTnUL3yT9juqKiRuti4is70nUaIiuSfKV1X4c
	 ANSe0CTLR5OKhnw1iNWVe8Wm5riCJzpQQG4AGm1OdVbRhftAB8Orq0EcTUaeYTDUx7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798110915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Oxf+g2icGSWzWfxuh5leK3yArJGpxbWxq+mQRKTBZDM=;
	b=gN1+icoUmGtpthQv1k4REZdQX0+2r8/mR7MCawVTSoHRFqQ5C7gQNFNya53Z7p71CTHn
	 Eh+qYsfLYMgug54MBOPQfq5U75Ob72ZFQu0eWhTRD/QDX3y6FvRJAJ50t8+NZ25fqJWb0
	 jvLhstXhjL4q2z8KRPjLOTnAFFU7aDUtTOukPzzBVrchVJr0JR9f7JCTrf9RtBmNFF2jW
	 FYnXFEdmudD7B0dBdGTmookZgVulo7Z+tpk9i/pnwiCEWZS2I1BhZrD1mQOZk3fzQ3/Iq
	 srah4LYxKM6kjLufuzsB134B53lt1km9zpYJTor8wTIzKoy8wupG6HO1Rd7io4qgsjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZrPZ4xQT;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 612F3606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 11:15:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 612F3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZrPZ4xQT
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso2839673c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 03:15:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798110913; x=1798715713; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Oxf+g2icGSWzWfxuh5leK3yArJGpxbWxq+mQRKTBZDM=;
        b=ZrPZ4xQTxfDTRDggvUY3TU2ZgrGA1Vr5ghQItV7KTIT5mXdyk6llOZp8LfrT0H70z3
         bUhoWYSQ8LMgBP94nJXmv8tUgjkTN+PoQ2hLICStKcoKiQwryLJ075Cdb/BbIwYjithJ
         9yuD+9oEUJy0xZsZrvBRiGVC9qloGXl/1y0W2zgnuPRR9cVnUM5mYUxyfEBuEykr/1RV
         pzFLZMqbZEzN33KEjGT+/Fj1dA43qlVFPtD7Tcr4m2bjpEM2LYoaYEp3ZFmSAP2kV/Cn
         R1LYzuo4fcTs1XIJo0tEFT17KtbjmRKeQyvo9i5kR8UXnZATbQtFj1tEm5/MQXVyhNp+
         eEKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798110913; x=1798715713;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Oxf+g2icGSWzWfxuh5leK3yArJGpxbWxq+mQRKTBZDM=;
        b=ryuooCO52nN7iK4CBGEkds73qdRmJs2sfHKgUxObFl//7AgX49sFxlyVHriwvyvLpJ
         GI2l90j5+QVZEQnVevb9CyorgBf7vp7tW17z9kCALxzqCMJ5zwCopdadTxvsZWm7YA01
         oZ5scTmYEgjw4zOvepZPNkJTnFDDrWmpLkQ0lrigcDZnucvQjTxHKAO+u99tF1o5u0qv
         7fqyPKVLL1PCo1IQ6KG31UxeZ5lLgQfA+65ZDV14RLfwNFhvQ+TjpyJTLZ2T4RBSBJdz
         Ya03StgRKST4e+T/Exnvu2d4doV7StdVp2kR9W/ebQSBXaWZTMU66azvodUrk75/4Vrm
         K6FA==
X-Gm-Message-State: AB4q+uEtGXeLWdWXlsNjs74SnZEUNY+A9MdPW2dArsMO03baLZmXemM3
	0f10io24Cg0Bs4w8aNU5rwSgyVloDoeuN1YOBX/tjSlJI84fpkYHALlz
X-Gm-Gg: AZFdTZfqo5gGk5+wOa6JxG0/ebtyY2X82d9T8D/i6JHBP0A69iy2alGz1q5ZWjMZgFL
	7/UKOq6Fqtd7qaLNTEvTsyjinw9dPaDg0gIPuGLkGGCbhtsqHXSqjFsH/vOoESPFQaH2Vr26pyJ
	NwDfvT5PC5hYnnQc9/fekqBce6OrSIvPzb93uskjSElhY57tZEB3tHSgfe6kL/UOjWXWdAI4A3s
	jusAEDL4+Vm284lWTvSWcFccgQ358i/J6gk594w9nS+YlrO4LAZ017otkCIt8GOyGCNfrDctIdd
	zVmuRPah3LoYoz4EJLbt1rmefQR1GUju3WWpQwWvu13f5iBCDuuTA/8Q4QoI1FtaR9tninSsJdW
	pxasLPxFUWQZCQsuA9En76xztttjzj7aNCx8EfPof/yJAVn/Rwh6SLb3LcRdVLl2PX3P/nSkNyd
	XAy6CzlLRmWXm2gNETb9HtOVC/Vb/20gZ4LUwrfXEBONxwDlJjdqvGVCdTuAer2X1WCyrbL2uAD
	YcKFvz5S13t4JNzkuQSCuCdmrEeDLVcs0KRWTMbzUtyn1aLQbFnb2lvoKFzB3Q6/t9K5B5dBtxe
	/TcCHzFusn/sOvYhdQyXm9an9R0ZbJIbr6cLhRhiyL1C9XdKR94WI0pirUeqUP0R/Ni/5jnEKqn
	DWmRwMbSmALs=
X-Received: by 2002:a05:7022:b043:10b0:1bb:5671:1717 with SMTP id a92af1059eb24-1c9b893cf98mr8585976c88.26.1798110913177;
        Thu, 24 Dec 2026 03:15:13 -0800 (PST)
Received: from localhost.localdomain (104.194.92.52.16clouds.com. [104.194.92.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm51427557c88.0.2026.12.24.03.15.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:15:12 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: linux-fsdevel@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Subject: [PATCH] proc: stop emitting /proc/softirqs rows on seq_file overflow
Date: Thu, 24 Dec 2026 11:15:09 +0000
Message-ID: <20261224111509.803325-1-xqjun0315@gmail.com>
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

/proc/softirqs is a single seq_file record. With 128 possible CPUs
it takes 15649 bytes, so a first read with 4 KiB pages runs
show_softirqs() three times. Even after the buffer fills, the loop
still fetches a counter for every possible CPU in each remaining row.

Check for overflow before starting each row. The seq_file core will
retry the whole record with a larger buffer. This adds one check per
row, rather than one per counter, and keeps all possible CPUs in the
output.

With 128 possible CPUs the 4 KiB and 8 KiB attempts now stop after
two and five rows respectively. Including the successful attempt,
this reduces counter accesses from 3840 to 2176. With 32 possible
CPUs the record fits in 4 KiB and no accesses are saved.

Tested with 1, 32, 33, 64 and 128 possible CPUs under x86-64 QEMU
TCG with maxcpus=1. Checked the header, all ten rows and the final
newline with 1, 7 and 8192 byte reads and a seek to the last byte.

Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
I used an AI coding assistant to help write the code.
 fs/proc/softirqs.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/proc/softirqs.c b/fs/proc/softirqs.c
index 9c545dca0..d7492f807 100644
--- a/fs/proc/softirqs.c
+++ b/fs/proc/softirqs.c
@@ -18,6 +18,9 @@ static int show_softirqs(struct seq_file *p, void *v)
 	seq_putc(p, '\n');
 
 	for (i = 0; i < NR_SOFTIRQS; i++) {
+		if (seq_has_overflowed(p))
+			break;
+
 		seq_printf(p, "%12s:", softirq_to_name[i]);
 		for_each_possible_cpu(j)
 			seq_put_decimal_ull_width(p, " ", kstat_softirqs_cpu(i, j), 10);
-- 
2.47.3

