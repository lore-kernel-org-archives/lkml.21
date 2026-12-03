Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323292;
	b=Ut2FQAJMwBV42HGgE2G101Q63niT0Wl9Z8is1blnQHP+AU0Jer5DHAi0X7v+mK7GZDlL
	 ra6ugP6RzkTXcJAffRpws1nTtN+lTtmZqTWcnc3zD0Wl4RFoL2FZahnrxwDNO3jcd8XBp
	 5JwwpuJj7zeBSEU1tnjBPwDzg9knZVCtc6sK0pWPcB7BYnhI0lkNXHCtKNoNpwtYOxuvg
	 ehY8Bxw1xSse4evxdmABMflGZDIfCnNctkxQSCgH6HEZoGq2j7vdprGzCljddpOJbnp1i
	 JPbYWExU+cm8nT7TGbNUfT6VKGAhj5eC5mBZzP9hkMp5AUGKvdkbLkKSsFOsb1EeDbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
	b=2Yptk8I41UEBJ8eZYoqhPPGTZ4+UBMhXoFYR9NbUaVC9KioAVi6/UTR4miP43NT1yvJE
	 X/X1z1s1CLSsDq9dJ5+f+yWU9ORQrcLrwN0Ok3Fn9Afc0wzxpvgthGzQ2fRLLOifndQKS
	 UbaMi1kXTVu037LN5PgZJlC9Qm1kwCl3/l8IJ8EAnWotLlI2H4+Ti7kdVXK0yuQJ1KNHt
	 o9gM49yJem1gk3QMLcAo3k9NBPaAr/oKSSl4f30IUeuNzNhxyq0K87CzemAbLdVvlifq0
	 jNjjL0qY4cEfqSCJSA7Cl0Rsrpc6jCya8KsXpH9JWmcGoL9+/0R9p1seRPPDhPhDwsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gqu89rj8;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57915606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 18:41:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57915606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gqu89rj8
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so128792c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 10:41:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796323291; x=1796928091; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=gqu89rj86TX6kIByQxq5DE3q5sLKPjI64DeL9TmMR5B2X4MF2xu82SgAT/Saramzrm
         rUZRFTznythwclRafcZxfR7fX6WIdspy86055f5qafCtir5TtEBNh0EL/MXWxvpQOVEI
         ltOUCVrD0vkhDmNR7PbXMwFW89S/mtM7Y+G59Dk03ysh0C9yqVqaQ2s6fyi/pCo1ruWb
         6RBC3qLRb81l7rq8fl9s2Ma24tFOYyemSHb8TBxlogG12EQth9MfIa5KJ1fiaOOaBgBk
         It8pXcyIi4CXSy9nfH7pOCDZQmm8J7F5iViiFVqTzt+yYBHUB1LKMDpJWJ+EM7Cjg7iH
         ry2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796323291; x=1796928091;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=kAczHKTEexb56ZVRUTfj2yAceP7kvCRSuUINOWrGkWR/QtM103YvVVLv/X41rKvwLf
         p9SfgRgSDI3Onb/Fc9CD+4Z1+2wAyLiMpvh9D1EqGGqIpBHCSGD2laWVUCFyvBbWjuuu
         cC6q4f4ZMcIhvK/AcGGqB4nIO0NHZ4WB67IOuMDOYEG8YYgjYv/d4Nw+u8tDoUImydSU
         e4Fi3EinMHtCsQTYF2l2wPZM+plqsVFD4S1ONGK7uz1ttv17Ui1wXNR2lcsGrISq7uiB
         QnQM2xyPLNlWNs0e73N8T/3VA67rqzsRuBnkYWFH7oBUSKjtpI/y8xQV0i+CVJOuzFuo
         outw==
X-Forwarded-Encrypted: i=1; AL+hErHUIZ2/FO+4h7Kzn3QsRUWuganGmhThX1hFe05hZdJg/rPPenvLQER9yL/detlCbiKLImRrrIOJEbSf3ls=@vger.kernel.org
X-Gm-Message-State: APuU4Z/FYaJhIFULvmb2ECYqDHxs4rM6n/EyVcT1VXpfN+MShQC60Bh6
	JlOEt9ibn2r50mh+7feD+6qbR8zWB4lZ8VLZ8Iz6ut7rjPkZZh5ywhSJzcXVJw==
X-Gm-Gg: AZFdTZeHyMcI9pmtLTFp4hz5e5Tm+S2mDQetv9QdCsSth0MQI7BHgnYdd75sMJRKY0P
	t6lkLbKemvtGfIt39UiIprOjekzMu4agg0YOA06YwBuy6P1LfY/x1x6L7FbJzxk2E7wgpNJ7sgO
	+NQ3MOHozXzweosN66URmW36toD5bYTY0SivVlOyjaCBPiUbof2KHSD8702LzK6ebtMLPZKFRLF
	hJeHhJk+1rtKHb3UsfHWazL9ww1c0Q9clQvRa2ocFz6dF7eejjBheZIbjjNxmW+tZ1JC95RcoHm
	L5ka+bQPC72d7NfwVzzTl+hMXD7W1dmS+xqilq7O6AhuN6WxE1Ei1xy90IKq5GJ1NTALd4bEpHb
	IFCUCKqZFOw27DNOvD2NgJItH19m9JtJL7e+KrMFLAKa7wpZmsSdsuk88M0pJJ3Q9xDUi+gi+Lr
	Tn3zgP+w13IX80x5WesbeYFtqeIEIQOIeLb+e8ZM6l2e+4Ps8/PknN64r3tZZoHT1xcyzEAqb/6
	SD6qcPd7a/zi9vkuqgAv/Yy4BnpOuue4NKK+or+/EpsW2GtvweorbLqHU/8Y9CT+5jb/BYethxg
	/xgifQzTHhbzb755aORfu9DzLG7cd0gg8xGwlgE/fmegOhBaAkMLn3L4fYfDlUi/avQGM8yfLg=
	=
X-Received: by 2002:a05:701b:4555:20b0:187:c940:21b9 with SMTP id a92af1059eb24-1b5568d53d4mr43673702c88.30.1796323291319;
        Thu, 03 Dec 2026 10:41:31 -0800 (PST)
Received: from localhost.localdomain ([103.149.158.169])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556847fdasm116212363c88.13.2026.12.03.10.41.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:41:30 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: tiwai@suse.de
Cc: jonathanh@nvidia.com,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	perex@perex.cz,
	sreekuttan2156239@gmail.com,
	thierry.reding@kernel.org
Subject: Re: [PATCH] ALSA: hda: tegra: Fix shortname truncation warning
Date: Thu,  3 Dec 2026 18:41:03 +0000
Message-ID: <20261203184103.6272-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <877bhrwtm3.wl-tiwai@suse.de>
References: <877bhrwtm3.wl-tiwai@suse.de>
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

Hi,

Thanks for applying the patch!

Best regards,
Sreeraj
