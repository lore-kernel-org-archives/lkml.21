Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374449;
	b=xfz/x94GghBcBTRc6DoRjwt305zihHkhy7DBB0S+pZPhhFIhHWRnDhUSvkZb7F26fHXd
	 03cDbNntf6iPXKOgCSBcWHWHPQexzUZwD1FDg3BU0ctWOPHRHkm/JlNIHTUirdXaLPvRH
	 fRnThbuYfHzgDOTyNgBkUX4+rJ4hzOXyKM4meQ0jZn6gAWQ8lRaVCvccvSZFXF3B7wdWf
	 6UmZFbpIIIJ8QUyWuiMA9jNqcNXJlzr1e4PdPvgr8nc7io2VYRRdW7BjtmcMgxuSOqaUK
	 NWOYVhYejT6lm4mh9LZ2To7L9pviWrVf6vEn/KIPBcSL4IEQCn8ZHfwTaBrA2nVVLrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=whOok1hFNTqQlTuIvNK4+rUQsK3V7YahE+Lo0klehLM=;
	b=gchqebYz/S2CG8sN3C97ha71/675RZb8o7S1ig+1PADzcgH1lbpHu3Aim+2j0VEIV6AZ
	 M81kkLFjd3Y0hFGYyvyM9BEH7w9e610uCOWnUUQE9XDA8SJirrcFVUR4B21hHd9SU09+x
	 E5weU1PRlvUjUyseS/kokok28Ctd3C16zAPtB2t43hTKnd7DRJZxR9IOV0IDbYOFho+WG
	 n37RyU0yDt6F72yqLzT7dlwNlfGZibAKe01hUgJ1menU4R07E+WfJozI91d+U2Dvv9bcr
	 0881lQDO3voEvfh7cIT2b8AVk/mZ37D1F3cBPwuP+9ynAcydqjLum86odByqXpbJvPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q4d2b7Qk;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 391DC606A6A7
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:40:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 391DC606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q4d2b7Qk
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386a65fca25so1618471eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:40:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797374447; x=1797979247; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=whOok1hFNTqQlTuIvNK4+rUQsK3V7YahE+Lo0klehLM=;
        b=Q4d2b7Qkh0XXMOtFnyijGynuOK8qKSLyBK/BNiqZdwdIGbh2UMP7YUlL8p8rzEISB1
         SBis6Yii4o8AjKw7DSGvP53LAVYsJQAsPY+bgL31JE524NEWaTzBLRIVxeWR9M3zM57t
         5kGpG2c9QijYnYifMM4CL+XG7fab6Gmzvum8WU+gFLqGoOVLR1/Dfw69jA0dfBa1s1lt
         GxuJe6ZG9y1SnK3dOwo59AbOCnOM6HXjArl5mHptRfyPlPR4smqf9vDUIwG261fCL2fH
         dNsD0dfYlPFqQMC7mgHafEPScpLyfhiaRROfM+49wUS1cHDublW9J0XffAzmHnUS5pKm
         1UAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374447; x=1797979247;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=whOok1hFNTqQlTuIvNK4+rUQsK3V7YahE+Lo0klehLM=;
        b=x0iXe4gJG4FIxvwGWEr30Tp1zcwnhNGGJPICriJOyL3YROPg403ysHL904HcDE6zef
         WUOy713NLMFI3JcyZEqHIz5f8YwMbcmqnwEuTTvdOaBNSFUF9lidp1LL8cqhRFB0rse5
         U9hoy20h2DgmsFQls3o2PEuz0Kjngv9Vby0kVP1WRv/PB+6mmTv9tLWDNeW5uoZhhGLV
         U0OKSEQuWsug1CfgBaciOxhKaUqWS/gS+7SsD74u3LOjk1FcOx8Y28PnGzl+PxnciTBs
         Ugavfl8u8gLVF36hMJXVrYtf6RUzk83gdJyPHZajBNATRtUsKen09TUtSptq0tmcCf/U
         oloQ==
X-Forwarded-Encrypted: i=1; AL+hErEnjpJNgosGuVBizDDIC3f3t7QmnAGooBxtwOPwZH0XfG1JLsQIeKRn7HFnPKBEJTSUGUt2qxUGqe//a8A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsjkbcHlaadrwY9xFCHs0CWlTlBFHgQzsWjOt/b7c16JHCdDJW
	CZ2St96YPlueNqZPNDx6mvWFmcjUKwCZYzuHjRCwVLmkJ2K1VDdyZ/i6fsD6h8v/VBr2ea4GHma
	1/hks2mv6Yg==
X-Received: from dyvp27.prod.google.com ([2002:a05:693c:885b:b0:386:a06c:3241])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:5b83:b0:386:a816:ca16
 with SMTP id 5a478bee46e88-38a57668f33mr102856eec.15.1797374446845; Tue, 15
 Dec 2026 14:40:46 -0800 (PST)
Date: Tue, 15 Dec 2026 14:40:38 -0800
In-Reply-To: <20261215224040.2178750-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261215224040.2178750-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215224040.2178750-2-irogers@google.com>
Subject: [PATCH 1/2] media: cxd2099: Set .owner = THIS_MODULE in dvb_ca_en50221
From: Ian Rogers <irogers@google.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Jasmin Jessich <jasmin@anw.at>, Ralph Metzler <rjkm@metzlerbros.de>, 
	Oliver Endriss <o.endriss@gmx.de>, Daniel Scheller <d.scheller@gmx.net>, linux-media@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

dvb_ca_en50221_io_open() calls try_module_get(ca->pub->owner) when
/dev/dvb/adapterX/caY is opened, and every other dvb_ca_en50221_init()
driver sets .owner = THIS_MODULE. Although current in-tree callers
attach cxd2099 via dvb_module_probe() and call dvb_ca_en50221_release()
before dvb_module_release(), en_templ omits .owner.

Set .owner = THIS_MODULE in en_templ for consistency with other
dvb_ca_en50221 drivers and in preparation for annotating
struct dvb_ca_en50221::owner with __must_init.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/media/dvb-frontends/cxd2099.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/dvb-frontends/cxd2099.c b/drivers/media/dvb-frontends/cxd2099.c
index e6110af1edcd..dfb9b4de803b 100644
--- a/drivers/media/dvb-frontends/cxd2099.c
+++ b/drivers/media/dvb-frontends/cxd2099.c
@@ -586,6 +586,7 @@ static int write_data(struct dvb_ca_en50221 *ca, int slot, u8 *ebuf, int ecount)
 }
 
 static const struct dvb_ca_en50221 en_templ = {
+	.owner               = THIS_MODULE,
 	.read_attribute_mem  = read_attribute_mem,
 	.write_attribute_mem = write_attribute_mem,
 	.read_cam_control    = read_cam_control,
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

