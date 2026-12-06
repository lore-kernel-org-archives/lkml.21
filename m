Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796596550;
	b=xYJ8UxKWIdUtNhlGKsuBIDI0Erf+JP1PLP++1eOPt/6P3GmrtmWHP7yBFuZRNwLTYI0v
	 Oxa84Bk2CvBBHCsY/VBT2EfPqH0xmE64ITgz9BCm9w+GSE7x+gV7KDe8IAySj2Iju48Ij
	 P9qsrl19/4gk3NyBDSssIBN5+8chcVkAospBfoYoJvpqT1EyN6Dlnc4WS7NOm0Q+D7Rfx
	 4Ocb81W5EYJAUS562pbaUJPcl6rF8wywfVvlxxepA0MSSCJue1RNN992IX7uz2sJ3EDgW
	 Dra08XQOS3ivAcPZVoZOilBxmr3fJqjDkt6jqWJIamWYjkQPd8Um+cqolozlFc/o7nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=VmiCLr4WhuJmvDLMWBeCRfNpui8jkCs9ovAlXr1cye4=;
	b=y0/KuO4UkMCvLfVbSiYA0ddcCuTiMrvgx4lfXkRYEQoA+w1IZ/X8nkkKS69DpbOXUFzm
	 SDE08cKMEkoD4Iugl5fwtepFn+zduR13nMaw54re6ALGrQmS2H7IOmcF37AVg7linPGUl
	 sA7lEPDgoLjZHUugieuyRCC3yT5IO6j867hIv62qA3rIRIHStstqVAVUIifUvuxAFJHHC
	 RpdiJbW9DcEHhYW6FQeKVl66e1c2a4d/kHiKyO/OzY4V6+intkYH0TqY8O6sjXPzzaLAR
	 gkI2iwj3ZTJ+EqfmC4EbJaE7o+nxL34GzFigAC/OhAa6r1BeOTYRSaTwpK3IXTWskSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TR3T0mqZ;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13086606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 22:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13086606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TR3T0mqZ
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-387609bc451so1336289eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 14:35:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796596549; x=1797201349; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VmiCLr4WhuJmvDLMWBeCRfNpui8jkCs9ovAlXr1cye4=;
        b=TR3T0mqZDFxr2ZPQ2rgpw6ARqOR86aZiZxyRrjNTR8l7cgHrmj2dB+Mu8OxTMgL0lz
         x1CGeeVPvp8wWi3uGV2g3XS3938f6Oz2h0ZnUIFlwkLQwC+NnQID7uOBBxUv6uiLzbki
         l6QnAYujXaEjvqAxRnL/xMuhxsjHvbpJQhKAZb9A770quz2OCRwTEU0lZeb8th17UncM
         8L9p7xFtjVmK8gF7wiSZwi8k7maYSyzHCylVL4K+bniMTDOofJJzctBEN4lxzkC/sJDj
         0+7FeTIGTkcD39+fiEbM32ygyK0r/n95b+pmdMIYM1dRHrcyJBmE5bCjwfxOcarcjPc7
         4x5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796596549; x=1797201349;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VmiCLr4WhuJmvDLMWBeCRfNpui8jkCs9ovAlXr1cye4=;
        b=XYABhGb8B5rRExoSNgADVvjU/hrRlidJqr9D//3zzo1/VN6ePy9VUHBAHxs5eqs0YL
         H0RbUil2H3210JE0LSul7uLDOX9f7/GdjwMU+BJYxAwa2riHqzUDyQQ1YTkyttk19TSq
         fy2tZGmTYw9I0HQRJPXvHEgYzxbY6ooXlPq5PSpFzQqax3QIhO8IZ0ui55W3rXcFT1sL
         I/JnF0olpV0zt0ATtm3QLH3ufTbBZckw+1iSCEPE0GAdpf2M936yqlBGYAXs3h1FvvSQ
         RHE4s07tqAfy7sms40TrDsvPuFg7XgWDchc6pmvZ2Xf2xdfYndbHgg6rJ0s0+9U6RMQj
         Grgw==
X-Forwarded-Encrypted: i=1; AL+hErFyh6A3cQUkYAYGHTWJb1g1uGBJq5ips8fIuSL6xe4b7+G4iB7R7tX7xectD22gQyXqHa9I3s/VMsmsKmk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/bk0W8nG46sjORUZD76MZd1JVUKDy7EsBEQyVMzVfHSpQfJsQV
	FdcwK/vRLFvsdj0dLps6XXBRahwBNAhH3UsKczRp03pgqLv1tJ3U7xPH7Lzo/yPn
X-Gm-Gg: AZFdTZf0pd8g5ZEDRKL6beYMVrdD9kQQvlBd1kiYpcgEXQF4+Vv7njhw0PHmVvZvy2+
	CQGZ90Nieg9KCXTp33DsqoAeBNKB0a23k5qzWhnqLvQBZGsXuRf830oD6sAZuQJ3eAuTzPXQlXU
	au/ihsTiVVEUX5OUKiI612tY5fgC6vVIi8WpYUx8PT0d5v2abxhoOuSl+D1YpgFBbOowgI0G/Z6
	fiAWgRZfj80OMhfn/3lyCPuuSZw74X6L4QfsdyzPTdvcHhrVO7XUnO75MxZkDyL+u9yKFMcOMNN
	sD8qYDgQlc1VDz7l6NwO20fWvYkGuTp4yT4auPiOp+ICYCtRGLLqFKLg7lPJYKzx3AHHaD6weXW
	gCxYAwo1PyvxGKHa0Wl/1zadjfm7RVByAPW/zfuzcd+M2Yg/ZoG0KiBi/ZXFC/IuPocNkQxJ66B
	HCBI/6T91KsY/57GvFEDqgj01tamSQY7tjk+mDAy4b9mFZD2LKnDJTXWcKgrPuiQ2oIdGETMGMB
	+zDLbHkxc4/mWEHIj5ws4msOaxxyaGt6ZMK9tnKufT3qjdbdWASctgWuqliKZjHtbTxk8+49+X8
	iIfkp0a36srkrzkgF+ejHu4HP18P/wCh47TlLr+9EPzq1EChkqBnfDh2xfmsFBrjZjepnCf8/6m
	E7BIRhXRz
X-Received: by 2002:a05:7300:10d:b0:386:96fb:28c with SMTP id 5a478bee46e88-38742d9b0dfmr12632683eec.18.1796596549145;
        Sun, 06 Dec 2026 14:35:49 -0800 (PST)
Received: from ?IPV6:2607:f598:b3da:290:e468:4155:5271:1f1f? ([2607:f598:b3da:290:e468:4155:5271:1f1f])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c102esm35905223eec.13.2026.12.06.14.35.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 14:35:48 -0800 (PST)
Message-ID: <8e70ca3d-213c-4dc8-9f93-79246ca0c760@gmail.com>
Date: Sun, 6 Dec 2026 14:35:47 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Bozhen Peng <bozhenpeng93@gmail.com>
Subject: [PATCH v5 3/4] platform/x86: bitland-mifs-wmi: Allow skipping profile
 restoration on resume
To: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
 Mingyou Chen <qby140326@gmail.com>, Ilya Gladyshev <ilya.gladyshev@linux.dev>
Cc: Hans de Goede <hansg@kernel.org>, Armin Wolf <W_Armin@gmx.de>,
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
References: <1877df10-8cce-426e-942a-789de5f65f80@gmail.com>
Content-Language: en-US
In-Reply-To: <1877df10-8cce-426e-942a-789de5f65f80@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

I found that HPT firmware handles the profile across s2idle: it keeps
performance on AC and selects balanced if I unplug the charger during
sleep. I observed both cases with the resume profile writes disabled.

Add a quirk to let such models keep the firmware-selected profile.
Existing models continue to restore the saved profile.

Signed-off-by: Bozhen Peng <bozhenpeng93@gmail.com>
---
 drivers/platform/x86/bitland-mifs-wmi.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
index a0665b6b224725f9400b7c2847f33dcf564b78da..1ba7375ae025261122797ca87b4a71ee0d4d5fa1 100644
--- a/drivers/platform/x86/bitland-mifs-wmi.c
+++ b/drivers/platform/x86/bitland-mifs-wmi.c
@@ -120,6 +120,7 @@ struct bitland_mifs_quirks {
 
 	bool return_code_at_end;
 	bool skip_ac_type_check;
+	bool skip_profile_restore; /* Firmware handles the profile on resume */
 };
 
 static const struct bitland_profile_entry default_profile_entries[] = {
@@ -588,8 +589,9 @@ static int bitland_mifs_wmi_resume(struct device *dev)
 	struct bitland_mifs_wmi_data *data = dev_get_drvdata(dev);
 	int ret;
 
-	/* Skip event device, or nothing was saved on suspend */
-	if (!data->pp_dev || !data->profile_saved)
+	/* Skip event device, firmware-managed profiles, or missing saved state */
+	if (!data->pp_dev || data->quirks->skip_profile_restore ||
+	    !data->profile_saved)
 		return 0;
 
 	ret = laptop_profile_set(dev, data->saved_profile);
