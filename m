Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797646484;
	b=pzvQItEVigHNcm3EPEaIjg8GOfHOFDdZ6heaNJk0b4FBI5yn+P8YvZ1cFuXR0TR7XRib
	 RDY3+pqF0kipqcmVpih51sJVHXw1LBjE+JDdCdzWmT+DC1Dy2/huoZX52JG4qoJa8U3Qy
	 5YCeXrgm/d5ie2Ut6brawwh4Zi9LHmtnXuGUlE4NCGAOTsri+88QhOUS7fjd8Cfv+5jWN
	 RbMbNG9zzOcmMpR9/yjx712Ftnz05G26kOEGTHWBWBYmR0GxR06uKCtJKLDRmAQK99XST
	 KgzUjyi8XSTG5153405VTvs3gKRSgm1ydLMR2CEFXPoHmsHWYCl/K5ApskophPthadw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797646484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=+soOs4lVUGk06jZrCJPCA5nPeKNWkuld9bnJ4z0/X/M=;
	b=kfMxhJsEaHnZyrCQsI8ck/2N3KpiDRcZD1r2wv8DsKGhLZKF5edDoQdJsEWvCD12Slxm
	 MNUDmrwbnGETu8R5qBz+8xO7rW7cpm+nI9/iLm1ERKiw2JT83im94RzcYbHiitJkE+WvC
	 MM6InQvvKokB+SHsfuY26BGihkyUEW/lADNXFnuyz/VpUxE9+5uH+XQlg3lgvMIulbHcs
	 N4xVg7T9JnQ2ZXjNMHOTRmWAv/OWXhxRDXEkXtsYzvaLTCAOxg4TN/ieMqKHV84GWhuTJ
	 HmqsMH7xK6XLsf40tatz1eYPFB8d1KJXwWTub3oXKKhYFCXLbyXZuc81z6tR5w233ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--akorn.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JDVg2vZh;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA0F0606A32E
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 02:14:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA0F0606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--akorn.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JDVg2vZh
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b539019e1aso2155727a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:14:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797646483; x=1798251283; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+soOs4lVUGk06jZrCJPCA5nPeKNWkuld9bnJ4z0/X/M=;
        b=JDVg2vZhRbbklQGWi1WlPRZTtGH6OvLWZrVmpsD3FrnBVx7423kCFP7iJlLnAMZUPz
         0ypC70VZ9fkjiW01Ec1QZUJTJIALWODFi94tU4VixV6tamJm7vpMboyLT0+t44veOmTH
         ptXTYVL00UfGwztnK6MJqGUGigZ7YZVsGVVbIx+vf4IVqyqnLfsN/T5eulvWoiH+VisP
         XoCgQ3rlpMy2F7iwEhHA0nKRPAJ6ZtuHhfmUYE3Uag63LR1s9G9FJWrUYDUdzhaeEpXu
         Vd/+ztaFCqgXJwcGrVxNWSCRVkjFbA8x2iU+t0iwvz2bPZoL5rBTlmMsBEVZPP3ryd/C
         3iXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797646483; x=1798251283;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+soOs4lVUGk06jZrCJPCA5nPeKNWkuld9bnJ4z0/X/M=;
        b=GBEZQL0hpIVtqNlrLZsFHYHBO4jI8clgVYYwubFL4LwYKMuqkfxFzZAa/x4HHCPqId
         pTtm2QxxBZJ2Cyt/v7LoktDmE3oWL9PvBILhzqMv+PLDFrNVH0qMZHGiUl6vsehlfLYW
         9/SznY7YnGlaVUW0YV+aPgc1WdJFedTCnMNNBytKu9SWuG45inDC7KJ9A/Hu7Z3aTkeZ
         SjGpgB6KYzpi2bxOH7DtyTVaRJaUtDG1ZnyS4Isc02vYD2ej02yIGrbH1FwTjJXU3TZN
         3CtaVKvw29QWbp6ayrPwRvGsO6Mdb6VmsmcqYLsJhqe7P5GFLvvgsUXxHsYaHngUCVQd
         rFhA==
X-Forwarded-Encrypted: i=1; AL+hErGGsrYPccwAuHF3TDyl7mH7lSll2+4+NOK/Po2ctdTGoRQuxSm9P/6iKlscQT5LBbJCuCabUJaSVWNC/20=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkX8yRp+wJuBdsIX23GGq8QHAhfJnD7F+fiUraSdZS0vAS1eDd
	I7GD9OXGX7L2HSdhJJPq/ReIeE6HNimEbSPyBXZtMm8LdqLtG4JHAPHcqtE+lNEPqNxZEq0z8GT
	CuA==
X-Received: from pguo19.prod.google.com ([2002:a65:6a53:0:b0:ce1:55dd:9b74])
 (user=akorn job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:35c6:b0:3b9:5b16:8e00
 with SMTP id 98e67ed59e1d1-3b9b35f176amr394771a91.3.1797646483017; Fri, 18
 Dec 2026 18:14:43 -0800 (PST)
Date: Sat, 19 Dec 2026 02:14:31 +0000
In-Reply-To: <cover.1797645133.git.akorn@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797645133.git.akorn@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <ffe3912bcc9b79ff2ac4e005c3d8389f6975bdb5.1797645133.git.akorn@google.com>
Subject: [PATCH v2 1/4] hwmon: (max20826) Mark pages as virtual in direct
 addressing mode
From: Arthur Korn <akorn@google.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: "=?UTF-8?q?Nuno=20S=C3=A1?=" <nuno.sa@analog.com>, linux-hwmon@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Arthur Korn <akorn@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

In direct addressing mode (when st->client_b is populated), max20826
addresses Rail B via a separate I2C client and does not use PMBUS_PAGE.
However, max20826_setup() sets info->pages to 2 without marking the
pages with PMBUS_PAGE_VIRTUAL, relying on its own I2C callbacks to
avoid pmbus_set_page().

Mark the configured pages with PMBUS_PAGE_VIRTUAL when st->client_b is
set so direct PMBUS_PAGE accesses in pmbus_core do not issue unsupported
PMBUS_PAGE transactions in direct mode.

This patch and commit message were drafted with assistance from Gemini.

Signed-off-by: Arthur Korn <akorn@google.com>
Reviewed-by: Nuno S=C3=A1 <nuno.sa@analog.com>
---
Changes since v1:
- Added Reviewed-by: Nuno S=C3=A1 <nuno.sa@analog.com>.

 drivers/hwmon/pmbus/max20826.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/hwmon/pmbus/max20826.c b/drivers/hwmon/pmbus/max20826.=
c
index 47ec2be..7806856 100644
--- a/drivers/hwmon/pmbus/max20826.c
+++ b/drivers/hwmon/pmbus/max20826.c
@@ -784,6 +784,9 @@ static int max20826_setup(struct max20826 *st)
 	if (ret < 0)
 		return ret;
=20
+	if (st->client_b)
+		info->func[RAIL_A] |=3D PMBUS_PAGE_VIRTUAL;
+
 	ret =3D max20826_set_vout_interface(st, st->client, RAIL_A);
 	if (ret < 0)
 		return ret;
@@ -835,6 +838,9 @@ static int max20826_setup(struct max20826 *st)
 				     PMBUS_HAVE_STATUS_INPUT | PMBUS_HAVE_PIN | PMBUS_HAVE_POUT |
 				     PMBUS_PHASE_VIRTUAL;
=20
+		if (st->client_b)
+			info->func[RAIL_B] |=3D PMBUS_PAGE_VIRTUAL;
+
 		if (IS_ENABLED(CONFIG_SENSORS_MAX20826_REGULATOR))
 			info->num_regulators =3D 2;
=20
--=20
2.98.0.rc1.278.g4ba0cf19fe-goog

