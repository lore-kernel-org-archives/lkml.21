Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798063937;
	b=BFVheUQ/YDpjuiaO2H1IgUJiMrUBNvsG1W7lPhYIkHz2Uhxtw8axmO2N9OE6kR4Q7aR3
	 gtTytxlYu5UDL11fAnzF6QU2XtY6X//ADmmrVruXT5GUXuB8ygS/2Qua6edqQ94Ybc9qy
	 D6kCBClfaL9wDp+BgTztZqhhhzqo/mF5/5x3q59WKP42U3tL6hQ/cNlK4cu0druU2IpL8
	 gvfkNKKs+HVc2nm1wQnHTp0bjELd0/CXLshrTOppvi+fwe+Bpfeh16OsE1ONGOrymHKw6
	 2bVM9whlOVnUWP1DWXtD3AhsJWhNJXsoo22322UcyeVfDRZXaxPPGHAWy4kX6sHNTrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6/Sok4hAy3SP2X9RgwB5MkhfcDeERrAEkkekzMFxTEM=;
	b=Gb373lodND3EPAwSeGaDqLCUARDREFO9gx6FSp2r3o5EeZVJ8Ueo+ndqpvYrE0KeHs6k
	 RRaj6UW8DYUYAmaRCVgYZog/spATXulZVQMovCrhZCRqet8xFtNyKjcvECTCtPF9z5OAb
	 rTUszQNJHqTE2nKghUg9OHbOU9coKzIawjxOsd03CfadnfgT/m6PbJlbxYiy5ElwI2n89
	 rvbc3x2U2HrC+m3yddYC1kV9e1q4kmyOrKW6oGGstGYvVHMOj4g10YXVntVyrnM9bliGF
	 kpXXjsTqMSFTxlcHo5K4TsVNPD0CFr81ui1p9zoVQiw3gDHB/xAFaj0iBq9CEovTCeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P0MWoOJ3;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3983606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3983606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P0MWoOJ3
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38aa699ce1cso3996562eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:12:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798063936; x=1798668736; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6/Sok4hAy3SP2X9RgwB5MkhfcDeERrAEkkekzMFxTEM=;
        b=P0MWoOJ39cyaB2tehjafmXxu/GruYne6zeEHEa8ICMKCiMfP1FrmT01HaJf4xZevft
         omV/yaiQdOop5/yELKhX2ipKg3DqzrR8HGKBL3VzX5OiI33zeS8+bUpEWOuae9P/GrPC
         5BqqTrso327c1UACStkIecoEIDIku3vXImM9fvJfj6BJpAId2gwz1kshu/jKjJu8SIw5
         +/1LFCvVj5iGYh2dSoiqAdJTxB0tVYZCYsY1OONFGS0nbXu9gY/xD9uWPOOG1QwpThGB
         tJchf4IIx6bQh4fTSD0zPfA8Sd1vZyZSEiTHYRgB4C8h3rTXNi4ukoKPpboiw6+U8Uta
         6h7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798063936; x=1798668736;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6/Sok4hAy3SP2X9RgwB5MkhfcDeERrAEkkekzMFxTEM=;
        b=ziPgUT97SHjz36ldBtvbQ06+W4iRszFiKW6edOVebE/CZ3BgV3nvcSd7wHz0sEHJl6
         5rmEAa0r12x2zAbMH/UX79lRWcow6+doaO2FFh6etOLtVT4UbpQduy1voxGdqcoA89b8
         y8VrmrjqfwcdFbSyvJ/1es24zC6mzWEYzibO/xT+RtGBORtCTp6UoboWo/H/5NdS2jYn
         TTQgpmKuhKefE8AqDKmv2+HN8Nv3bMW8vBMPzIcE9SYdkX2uKXwUruGv8Hr3hjxMGwoV
         meikJlVbDrkD61TSPoq4wiTsX3wqelcxft6ufLCqyOoy576EJTJvOyVFLHYSKeQ/Lw8+
         HsfA==
X-Forwarded-Encrypted: i=1; AL+hErH4cdNE3rP58NyFN+7dg+JvtE257tJMGnb8FRq++xOsqWCnARvu1UMfxinQpHerK3M32r/LJKrQ/M6lZoI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlmmc8ZvoVzzoS01rsviHZqmoOATC39hfSQ4gyJqXwqLNJ8Omn
	vWzodQP/6wrUvBi34Hozg7X8fZ1i+3A8eqzYwDbLCao4QN/fEZNxQdkRG/cebGzlRYFDcq/S
X-Gm-Gg: AZFdTZfsh1M+SyzAy6qQFNtnxOhG4syKgsHuQS5upOUT/2RTesuQxkrZiMghvFsn2Hd
	44R49o2eptMW26ghmxonNIek1C1JYslbePmDvD/nnpAjW7R35H5A/E76wZQInYquXqxZ+dBEnUQ
	I2oOmZMALj+kWSt6Z+N56V/QmErEm/hc6oZzqOXP9HQOCC7y7Dp4AlU+Xm2uPxHGmCvsD1nWS89
	lthKbfX40fdnVXEv0uRvqMMtDbNY97PqCaPYu+N8Aphc4t4ZDzCIrFJR/NJSj6lH0lg7wSSy5wj
	SoSD3qedoR7Q/wl82B10I/+gRpwYD/ssq79TuX992ThcXL3fWiH2PAmLZYVh2flUyEOexKnXB85
	Ajymo0Rw4JcrNlWOLaWPx1mZJYp3SMtML/SGSaiHAFIV2812RykudTpDrD+4fCgE51g3bpGIfQj
	g6plKBfZlBy7ruSkhejlzaGILp8aeHXQGy/4oTwmtgTQl694g2y4bfTuoxBgJUnLVwsMb7697gq
	vIWE6eZhzODIuI0zQo7PzgViMQ55mWh6W323rVOO5lKqC7xjPvTpL/napAoKz9230FZIeacyqRd
	1Jq8S+86Vvt5zVPZtiWkS4I9HZyMjye4WuWWhTC/UyKkwe8TsMX3dsXP2efz4TxKNdjDwA==
X-Received: by 2002:a05:7300:2302:b0:38a:3d57:ac0 with SMTP id 5a478bee46e88-38b145b171cmr8300365eec.0.1798063935537;
        Wed, 23 Dec 2026 14:12:15 -0800 (PST)
Received: from LMmOS-ACMY47NJV27 ([187.15.100.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm7245983eec.8.2026.12.23.14.12.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 14:12:15 -0800 (PST)
From: "Hoa X. Nguyen" <nxhoa96@gmail.com>
To: phil@philpotter.co.uk
Cc: jay@artiphishell.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] cdrom: bound the device-supplied offset in cdrom_mrw_set_lba_space
Date: Thu, 24 Dec 2026 05:12:10 +0700
Message-ID: <20261223221210.28268-1-nxhoa96@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <ayxFHjM1wJ_kp_vt@equinox>
References: <ayxFHjM1wJ_kp_vt@equinox>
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

Hi Phil,

Yes, stripping is fine, please send it on. Thank you for the effort in
build testing it.

Thanks,
Hoa
