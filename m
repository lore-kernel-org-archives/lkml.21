Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526837;
	b=C1VqL/dIJkACPgKYv+IPO4m6PZjnG1ik0EE96vfXn40H4+uX+eWZcgTRH2/hnSllw6Ef
	 LzrXWvtF6FwFukI/WpiIFnIDZMtovM5olB8Q7Molt6sXuKlDJQAXNvW5YxWF2XNYBWTUp
	 2Exyuu/ZQKx0vmb6mLKHaPpVlmTjMBxRNazIRSRJcBcH/sLRgq2MK93u8Jr2lkUhCyWz6
	 yoqfe8ud2wcVEdIwlQMILay7AOq20ngFmWrBY7PkpAFvjQSQGejrZ+CBJFdCjttB+rDnB
	 VGhLs/8SBL/sKELXrMYbR8cX4v0la3LKkutQK32P8lBnAbrApjo5k6Syu8CrRJI78KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y50cjeBhwUAfztDk3eGI/526d1MkbhY1MNqIq9P5erk=;
	b=0/CB5sUBZusH+mRZj/7VvKKTR4csCujL8YYJnd0u4W15sa1MUpZRNahHx5f4bq+3npoY
	 ybDfo8IHRtsoCW14f42D216Rp1RhNi29u/ey7WYAtPEPwi9Y8eEMIhHpuhhvKmQQ/P45V
	 IUAgLYt/vpKhtm9b5YuQDlxgu5Dv3k3K9iCXLpb29aws7jSLvwvyUFsS78Tns14aBhxgf
	 6h+YDeFmNiKv2q4CTWnzKEQSYV/xmuOSTEgXV9RbjhSptJu6Gyqwe4nkNkgqyGR1UAA/n
	 T7eRyL9XrOI5OpJwJvHCdGAlyRTjGyYG/tk1KuBSG9P8u9DpAqB82zUun5Zt0YejL1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Q5L+66ud;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1641C6071D10
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1641C6071D10
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Q5L+66ud
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-49412eb1474so664414f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526835; x=1798131635; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y50cjeBhwUAfztDk3eGI/526d1MkbhY1MNqIq9P5erk=;
        b=Q5L+66ud2qY5J3R6165evR71xngzPllXbQvPoBcvLz37RylzS/oflZ9u6YJyna6oBU
         MytD7mHMExKOjNjwHoH77NG4ylXkhM7rJ+zb4WjoyujJjlH4PELOXs3PRYpbLlf2tRPz
         5CiYHdWQjkTH/bHkx7OeqjrhE0QhLsxh/QD/uWsh7gOsj1WdqexqK1mVU9mSjTNxOEju
         S0SwuhGbQbefoOx4Gxa3WUEUPkFc0bO5OpD4hQ9+2YeXCND4SM5J2cVn32qvES3FYRYU
         Ho4CnLAqaUon0oAonM6GRmc0k0Jk3L9LDFJ8n96DygtQDsAYYNEwaSvsbZ6aMNBiTFa5
         OKnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526835; x=1798131635;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y50cjeBhwUAfztDk3eGI/526d1MkbhY1MNqIq9P5erk=;
        b=Bl8bYLW/sQgR/jVYCZ5IKmQTsOV+Tk4kkZcH4fTWn+PEFaVVR0q+eEDqFne+em4XCj
         7E7evJ8PT4VG/RNeCu4wIE6ej9r0TfuWLfp5nFnODOPXivfVDg5eEy/FfinngDB/Z5WG
         DnJOLewpk2C3nwKy1mwQakvh1F5z0hSCXqqUBxxut2UvqJz6ohE3e9IsQX6UmBfPx3NM
         adTW4E3Jv67vnZsmOQlo1J/gLBiCArOHJ6+cZZq6dtNzzDaDgiqi4CAQip3DTETgp3Xb
         Y2TODWheh5PnZPWKSwqRfwc6goju3HjdsiS75Cvkrf8P/LrHoIShDzn+i2FmUkjUjF1h
         IJDA==
X-Forwarded-Encrypted: i=1; AL+hErFKbW5VanDECHxjkKoThSx/9MI0y+p1D1g3m8/wq5SIsb563vONkmakYN3PY56gKchuEe+AU+ZzFjYkHBQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEaJzjRWiwSrqQF2s+v9ORDof50cUYHsTJdkWQp6Ckj+fWktzVu
	2UKGNF7ssYc6zzYnuUejoQUv9l7Q9VQRmnR4kwEKeokVgBQJOHgublTnaJL8rYdKV74=
X-Gm-Gg: AZFdTZc4bPx8FSi50Ixm4YLVFY5cu/qe5FNu0tqLqDOov5IYuXz3i2UD3dNSFgQce2W
	uaVZMipKj/O44jZZddI9UmYleCwKQflNEOAcro0Q8JHfKl+2KVmWZq3cO7aaGOX7kMIzNSuUg8G
	Y++fRXFu2VHbFbHMZYSoIOjkNm/hNsH2xXCoN9dkVnbRSp2tGtI35T+esSD1tEhUyRbDv46jz5H
	C8i15Lb3vJcGckF/HojJ5Ulc9bcBU5s6UQloWJERYdbLMmxyuZMSUGNAxItmhnIKabiGnQkik2q
	qjruLYhZTaJvHa7RBKDnCqYggBTJO8Xva4TbuIS8j+VKL7G1593P2dnpkgg8Ssa94BNTI9zohkA
	fa+9L56ylLkQ6EufehiOOosCA/toycBgKtyz62lIccYOlPQRP6DFdgm+RzwaLKR+nF8XcMNmg01
	0rAUpfW+IgQvmgVCl+d9hLvCNGAVg/dSbML7qltjMYydYS566dlcgS/xFvtv5CRLn7uVSlRlTxQ
	Es8mkDO8jEquOivPaC6EkkF60FNSumsXvDeA8NHvayUxZK3X6iJdfTy+jOuQBtNkDURVZ9SAA/D
	KTl6ptIDMHWkohyGEBSwpeADBgL6/z3Q3DaKsaeNJrO+k2Zng+rUrVfPiBWER3ItkFN2Vs24MjC
	uJCs8r2GMTDusXWXV4rJLz8vFdQWaIwmntLR0xc918iMdUqUcUo0G
X-Received: by 2002:a5d:6f0d:0:b0:4d4:24e9:68de with SMTP id ffacd0b85a97d-4ec1df53157mr4591139f8f.57.1797526835520;
        Thu, 17 Dec 2026 09:00:35 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:35 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 40/43] ceph: check the trace length of snap messages
Date: Thu, 17 Dec 2026 17:59:52 +0100
Message-ID: <20261217165956.2732454-41-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217165956.2732454-1-max.kellermann@ionos.com>
References: <20261217165956.2732454-1-max.kellermann@ionos.com>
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

ceph_handle_snap() ignores the trace length in the message header and
parses realm records up to the end of the message.  A message that is
cut short between two realm records is therefore applied in part
without an error, e.g. without the realms of some ancestors, and the
client is not fenced.

Check that the trace fills the rest of the message, as the MDS encodes
it (its own decoder asserts this), and fence the client if not.

Fixes: 963b61eb041e ("ceph: snapshot management")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 6cc3806aa401..9df597f16bf2 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1044,7 +1044,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	int mds = session->s_mds;
 	u64 split;
 	int op;
-	int trace_len;
+	u32 trace_len;
 	struct ceph_snap_realm *realm = NULL;
 	void *p = msg->front.iov_base;
 	void *e = p + msg->front.iov_len;
@@ -1070,7 +1070,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	trace_len = le32_to_cpu(h->trace_len);
 	p += sizeof(*h);
 
-	doutc(cl, "from mds%d op %s split %llx tracelen %d\n", mds,
+	doutc(cl, "from mds%d op %s split %llx tracelen %u\n", mds,
 	      ceph_snap_op_name(op), split, trace_len);
 
 	/*
@@ -1086,6 +1086,10 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 			   array_size(num_split_realms, sizeof(*split_realms)),
 			   bad_lists);
 
+	/* the trace fills the rest of the message */
+	if (trace_len != e - p)
+		goto bad_lists;
+
 	down_write(&mdsc->snap_rwsem);
 	locked_rwsem = 1;
 
-- 
2.53.0

