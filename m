Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839578;
	b=2vqtQzAA4r1Zp2U2C5/kwrda+SYx/OYr2yHRknV/S1uvmvr2JxlZLzXQBxLxvmXU8UaX
	 p0fg5Zr1zkgdtKdcrslvw8jlAPxyPKI+KdCsa8Ocko0B+KO7bpzT1yTJhFzUAzsLLr0nm
	 yc2Wr3P+ia6Daa45hZQb0W3aaEOLEZsfMRCXwb+Kd4NYWFJo1U+ed521kIbN1YrhSfk5s
	 ynBxjfAMmp3+rVRmGR2sqQwLcjOIHPM4e57Gkxc/kzjP3YiF4W6wn7jDnDBcSP63TKDgV
	 4M7SDg9plpx49i4MGnhu8SO/poyNxvl+9JBwabFUpQjNxE0I5sTIkz6sFZayQl8HX7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Uz/k5iqaL5BDyQqRPh5KS1PjSkhss+BHnAjkJAdgwE4=;
	b=gabNWXP/R5imI6SImzIxa2IeTKg+7HsGKeop2V1aa3yAPvuQvnVYkEKua8YU5wjdMx66
	 rC9TTcWl2XN9Hf6ifXvwo7VorPgma5qpO0RBilS/xFh7fiXWJ8yqvKbwGFG8PjjtFoZtj
	 2B4LfHgQ/F0MSUgQAQ1TDCZrun76mk4rhoAc3VzhK9+r3AjodLGdyNoy7rwysaNOjFzRC
	 V5exRuq5jUMjyPaxuTy027/sQPfagtQ78PR5gEecSTT1XaVlvmreGJEKx+IRUGQdOznDY
	 FwyLWAKOTmcHCyQx7DN2AIU1rBc6IcYVEJ5FMp154eFbPBFd5IwRAQmbVy/brzS7dAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=E74lY2w7;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 655E96071C3F
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 655E96071C3F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=E74lY2w7
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso61906f8f.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839577; x=1798444377; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Uz/k5iqaL5BDyQqRPh5KS1PjSkhss+BHnAjkJAdgwE4=;
        b=E74lY2w7RFJo8M+pTys5VUC2Zl/lFMPPNUWs3iBUS7a7gl7M5b3uURjV5P5W/mV2Be
         5c9BUWhJBnWCMlmU9PT7VGDx46vBujQ+UEPLPHEU+6u1rzSZmugzrucMpbF1YgnWbSwg
         r/5cGOG8ZXxMubi5DH+7Wr422ooUtJHZEcl4PpQebookqhoLJIPb5BGaGGkaIVMh47Ei
         3o5lNnmlggGVzSXn7AGzX6fsrbq3/GGh57xP2p9owKbAQv2gR/WV5gD+rdV6RjIYyvDP
         P1vAmEDA4fQB0qp+aUXCmvwdUyYltw1xKzNhgElsdxIDP8xvq7M5bK/KoCelZkx4npFI
         C44Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839577; x=1798444377;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Uz/k5iqaL5BDyQqRPh5KS1PjSkhss+BHnAjkJAdgwE4=;
        b=eYVkLmDLkaIb6f/0r8GAD0+Lf/uBfMEHLAcUZ+eL9bamATlDhPTrOSyOJsBMAWG5ZI
         vI4D4oL1jGnlhxCxj6FLZpY1mxza8BHng9BAPlMW+Rqm2qfPoclTde1D9Suk9uaqtemu
         aAhNQVQqWi7ddEtB/11bj6YuhFbCjHG+QfiG14HRJU5uKfdiyKmS3d6XBR+pJQ4YLYKJ
         Q4hsLZbIgcALRPZFFCnjbDQ3hv96k1NZZIEc2jIFa8TvQoOB8TXy/tlMUGXUPSOm9pQO
         DfwAodtP2fU70Xtutihp0LXDGr5Qn3q7BDm3Ay9vI8Y4dBUH4OiSaVc4L2dmTmodKe2d
         q+gw==
X-Forwarded-Encrypted: i=1; AL+hErHKT0WekxAwfVF6SnhFtDhAat1piQhMPRRxfwVES2mgH1a+chDw96N0yhAtKmgjcAC4p5PSiOy+VT8g5a8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHa3ZohQ6TcJQhSb14/6N4wU2Kn2wptajXYLKTMDqyBiG/CKSb
	70+/Q3uZBIi0F6wk1K4163jREWmlACEAwXoPFxmlH0CSXgoM4jT0BdahctB4Sfnbtpo=
X-Gm-Gg: AZFdTZfZKcrNcY310aF5eV+CIcTUtNSflT2C2ZiOHw/8pnt8jjxIVr1/X+q+kGv94IX
	8oY8419+qz+a9GOPHU6ktJis5atbxrWDhhmzD3n0BVdcVhhLbLAJ+C98elr2kuSUDyb4qaB3V3X
	SPC3KRRw8kU2CZHOmUGvXozKpHyb8eV5C+hkKmbUXp5UhXv0l6RjeF3n2Akd2pOR1pHrLjhUXxg
	+2qfn/ASUfofpw/jCoRNgkDfhYL57/cKNVwN3TBfMWGidFpQ/J3dUDSPJFfwTrxL58PdOJWbTd8
	mzUgAW2y1JODoRhMxjyKz/gQYIP7HtqDAkQyEf85oJ5HgWQ/XLyPzJSwwYpHrDgLjaY48flvm26
	/0TZ1cCvuZhty6LSOhCsXmS4gUF3h3FhzFW7oXVuhPnVRoir6AVpY53jCuWR/GNUJcxZ0dwKGXd
	/KPzIHx5Dq7Hq2rofRW60ADFixY2RpS+/c5jKmjTLxjNkWDR5AjDEMIkyxaRvk+vQJY71+nnT1J
	popUnwduacnvdO+h5YSoNmbnIdA7L8gUIy/VxPmf0bwrtwJFrC/hi0x2QBpR/LgFVr1uCz34Wjd
	w1hn1XZbrqHCtYrxxDZ6r21YcjVStBUux93qJY0ejpd1ck0N2dsnzG/bQj+ytUIm5ZKuc4rdcDX
	qFxSYlPflrWelTldeLynNOkKOr16Jws1OF4JqcTm+kdaGH/MJAg==
X-Received: by 2002:a05:6000:41d9:b0:4ef:7564:2785 with SMTP id ffacd0b85a97d-4ef75642939mr8092619f8f.54.1797839576832;
        Sun, 20 Dec 2026 23:52:56 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:56 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 44/64] ceph: don't kick cap flushes of a failed async create
Date: Mon, 21 Dec 2026 08:51:49 +0100
Message-ID: <20261221075220.308494-45-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
References: <20261221075220.308494-1-max.kellermann@ionos.com>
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

When an async create fails, ceph_async_create_cb() passes
req->r_session to wake_async_create_waiters(), which kicks the cap
flushes of the new inode through it.  But the request may have no
session: handle_forward() puts it, and __do_request() may fail the
request before it gets a new one, e.g. because the client is fenced.
ceph_kick_flushing_inode_caps() then dereferences NULL.

The inode was just shut down, which removed its caps and cap flushes,
so there is nothing to kick: pass no session in this case.

Fixes: 4d9513cf6d20 ("ceph: wake waiters after failed async create")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 6083f730f397..a1a87129c307 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -608,7 +608,8 @@ static void wake_async_create_waiters(struct inode *inode,
 				      &ci->i_ceph_flags))
 			check_cap = true;
 	}
-	ceph_kick_flushing_inode_caps(session, ci);
+	if (session)
+		ceph_kick_flushing_inode_caps(session, ci);
 	spin_unlock(&ci->i_ceph_lock);
 
 	if (check_cap)
@@ -649,7 +650,8 @@ static void ceph_async_create_cb(struct ceph_mds_client *mdsc,
 		if (dinode) {
 			mapping_set_error(dinode->i_mapping, result);
 			ceph_inode_shutdown(dinode);
-			wake_async_create_waiters(dinode, req->r_session);
+			/* no caps left to flush */
+			wake_async_create_waiters(dinode, NULL);
 		}
 	}
 
-- 
2.53.0

