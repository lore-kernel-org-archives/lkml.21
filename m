Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797822516;
	b=mXtRMfKzgn+H1ftXpYt/40s0phxBHzNPe/XCcQ5gWMhsLNaxKVzMwcWsbl5jhTneenpV
	 1JwhQdE3KejLly1BYoeE3MZTbM9YFAhWolz4mM2MXP/w9dhhfPAbCVw85Xs4+MJg/ArE3
	 Zp0+ARQLXffBXu3Lob0XgeMe+Hs3aBAXykx73NXpGStiolYgYoI5TVS9fTGnhLO3vtLP9
	 ZNrZtjCr7WFev3Y8T8hjnQckeTsVKHAXIbGO1mhRlhCFYztBurcFVGor7BOHnHMz52oBV
	 0QP6f5GtYJJWSSxOpJC4LPzNNB2PXGojVl3YEZMSBb/MDBq6JqO5t3BqvyB2ZOGxB2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=p2d5yXl32x0NhoZbg0rISjRsWzfhWOIk+zg9BqeR7ZI=;
	b=GRGoRNaG4bA07MokpitFATcyetYFAL12Ro85EaObQjMxfngqcEf2ZDYNZHzvPujbbsiD
	 npJ7hlzC83efiCPG/ryZK6wdv87vNvNOXFvo+j1Vt6deI9FA3YnXfOsYFzBUUTPq+sXe0
	 9IR4RCiRH/a71UZ9qRpdUakJ6RO0PfNkJp1xqZqvH6hGKQD76hGO/sz1PgOidDu5+pRsH
	 os1smwiRg2NQBiLvhQuhk2Q7nUYXmd5ULWp7YQYrdnbpQf93h+qfNC70Vda5E0M3KXvMH
	 IYIU3yCIS+i8ZX0NYZ4eWrOObAPjrCxGYyheUxd/tjHH7Scy0xQaRCcaSTx/aDFDuzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cSpaBvgc;
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 310B660A2604
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:08:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 310B660A2604
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cSpaBvgc
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b8dd58ed59so15390747b3.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 19:08:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797822514; x=1798427314; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p2d5yXl32x0NhoZbg0rISjRsWzfhWOIk+zg9BqeR7ZI=;
        b=cSpaBvgcIBE7SRh5d44LoljMTmbrXeanz1H/uFHAnxoygbZl0kJsX4FGZ+Im9n11zh
         Vwqp4f9p90EQyhGSrj7N1pcLBHygxY2Ta8r/jv+sV8JmRNrNNord1WWT5exJfkzg9RxO
         gXpBT5CKrr8lZRAJQt5lD33o3LMF87uwCsFWWtI1cXYqK/ciFnNr96DEB5mxkL+A6xfD
         KyZ9izz0EkNnF1jBicw+hSDoi0HEu19AqNT6+jrtErInnwpsw50EKJOVMaTttN7Z3fjx
         /iPRpo3Zsu3MjAAiPuySWRegaJW3y0bfHS1bPeebsrXk6+f0y80++RawB9J2u91tYEC5
         cjPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797822514; x=1798427314;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p2d5yXl32x0NhoZbg0rISjRsWzfhWOIk+zg9BqeR7ZI=;
        b=L/Wa+QiY0IcyuaBAqIYp4qv5UYhpAWlE3MJhcJnnMlQEEz01/9P4wtcdEqdan9sAoU
         YibXq906uAVzxhVyWFXjx+8sWYnmzoM3riLTTlKRdLvj85EyZWrgLwVFQsHT2CHlgdcU
         8y5ZGGWB8IdtFdTbcPpHUu0KDRwoJpx5MSEtPZZ6SUX7lEjpaGfWYMaF/f4aZd0S+jS9
         AbWM0RDQDcGaU6q+7U3oCjxwd50bWyYktYvo/lmUmia8zwL61u6/EpJhxdLynu0cVukt
         xt8lbjbG1eCBX1XVbdiT+ndcbC0LX7hYjmhrUWX9kZrpXo5VBZAX1BMVkSopFKkHjcKq
         Kxig==
X-Forwarded-Encrypted: i=1; AL+hErGgbm24uYz9xmI/A17bnk80woQAWYEp5PWYqlaqLPdwfGFTmvYmajWe8HHbvJLGROfVOmb5cY4oWLyNldA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMtKVb9+7NT0mloi8ZIunRi+p03DBN3O+8TNGH+NSgTGZTFN81
	3+XP7J2rNjmCqSt4fWvskcu5G/6JTJGwjsMtqOKq3xMF6eZmrfYztxzr
X-Gm-Gg: AZFdTZeZKjUu7uR9e2MwwqemaErwVQFro7iXPHhQd7QnKYU+xq2o+7gZfwJTZofvW31
	Q28NaD6wj+5H+I+2BY/Aia+xRd+4rKB5Ivq1EWhuXjPG2Wgktt/sppJN+oJbD/Fbhwnn3JKh0dO
	V9CahMU+6GKfBWhdQb4DObRyaowH12ooJ+6F1GuNEUPLXDQHMbekn2rEkyihdDRoN40jz+fIUbs
	5BjEfKNhOdwywV6jIiO8lkJ2QML9csuijHglpU/bm2AJsU2XRBeRosj/Fm5rGWouC9mmWDDVAUA
	mIopvWwNJPjMHUasF8zRCYW1xSM/TMQB7diDxHDf7va9mGuhIoTUHbXfzuRC4UYVXKY5a0i0GFR
	cfFesA1EW9Etw/5bwumjhBqCToQiJkgk5yWhkrFP4HvYp+2lIyvE3qLPdCauXHDDyFqUvOf/GM2
	GM/ggAkN+Fzo1pFGBhChGarX27czpOzHhoEE4x/inlJ9xCLTOGPUHFs3jUJROv0T5fOu3VUwN2j
	EI/MPYiKGFwru7FAcarT6Z3GSSGYd4VvSsWoX6qLPqcEXUMaYssdQl89WIq6Qvo7u6AX1XZSPRs
	YMjKh5fj3Lq2WwAzeDRbi4weSDnjmA//Ge0ZC858tXatAcb8HWHHE3kC4ow4PJ7SHmBYPbwZyCo
	iAKIRmA==
X-Received: by 2002:a05:690c:4cb3:b0:8b8:eff3:b3db with SMTP id 00721157ae682-8b8eff3c1femr11644077b3.41.1797822514182;
        Sun, 20 Dec 2026 19:08:34 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2e5c522sm28532297b3.14.2026.12.20.19.08.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:08:33 -0800 (PST)
From: James Widner <jameswidner2@gmail.com>
To: Giovanni Cabiddu <giovanni.cabiddu@intel.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: qat-linux@intel.com,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Michael Bommarito <michael.bommarito@gmail.com>,
	Xin Zeng <xin.zeng@intel.com>
Subject: [PATCH 5/5] crypto: qat - record the remote setup size only after it is validated
Date: Mon, 21 Dec 2026 03:08:26 +0000
Message-ID: <20261221030826.2625330-6-jameswidner2@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221030826.2625330-1-jameswidner2@gmail.com>
References: <20261221030826.2625330-1-jameswidner2@gmail.com>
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

adf_gen4_vfmig_load_setup() stores the size of the remote setup data in
mdev->remote_setup_size before adf_gen4_vfmig_load_config() has compared
the remote device configuration with the local one, and it returns 0
right away on later calls when that size is set.

When the comparison fails the error is returned, but the size stays set.
qat_vf_resume_write() calls the function again on the next write, and
adf_gen4_vfmig_load_state() calls it before loading the state; both then
succeed without looking at the setup data. A writer that continues after
the failed write gets the state loaded although the capabilities, the
ring to service mapping or the compression capabilities of the source
device were found to be incompatible.

Set remote_setup_size once the configuration has been accepted.

This finding was researched and validated with substantial assistance
from LLM-based tools, including Codex Daybreak, DeepSeek 4.1 Heretic,
Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the submission
and take responsibility for it.

Fixes: f0bbfc391aa7 ("crypto: qat - implement interface for live migration")
Signed-off-by: James Widner <jameswidner2@gmail.com>
---
Not tested on QAT hardware or through the VFIO ioctl and write() path.
remote_setup_size is cleared only when the device is set up, opened or
reset, so it also stays set from one resume to the next; that is not
changed here.

 drivers/crypto/intel/qat/qat_common/adf_gen4_vf_mig.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/intel/qat/qat_common/adf_gen4_vf_mig.c b/drivers/crypto/intel/qat/qat_common/adf_gen4_vf_mig.c
index c79b916fd..de8a64ad2 100644
--- a/drivers/crypto/intel/qat/qat_common/adf_gen4_vf_mig.c
+++ b/drivers/crypto/intel/qat/qat_common/adf_gen4_vf_mig.c
@@ -994,8 +994,6 @@ static int adf_gen4_vfmig_load_setup(struct qat_mig_dev *mdev, int len)
 		return ret;
 	}
 
-	mdev->remote_setup_size = setup_size;
-
 	ret = adf_gen4_vfmig_load_config(accel_dev, vf_nr);
 	if (ret) {
 		dev_err(&GET_DEV(accel_dev),
@@ -1003,6 +1001,8 @@ static int adf_gen4_vfmig_load_setup(struct qat_mig_dev *mdev, int len)
 		return ret;
 	}
 
+	mdev->remote_setup_size = setup_size;
+
 	return 0;
 }
 
-- 
2.43.0

