Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666025;
	b=MWGn11ENrR3/+c3TJpe1b0YF/NsNNcW5EaZR4+FkRcW62OgrhnTVJr3rCDY5B4pAcQCf
	 LX4eIq6UWE3eEfHQt9GrSaai5Hlm9mBU9xCaM+4MKqMiMoeLAmyZQBHly6bD9uTOUA/Mb
	 FDB4ElDbdG348dNqSPcBfr5obzJ9K9p7NWoCXHkCxBcIGjJVF62Tk8/VFVqezKIQvqC06
	 Nf6dDfX8KTfbu6PFuX8QPlCB2dxHq4ozvHfus0Kt0LsSqq5BnL1HeKjWnLtZN/Ylht2Q/
	 zxL7Y+admxzXXEnn9k+9lnMebDayvQsys/7I5y+To9TS1+D3MRjs3QEBIu4+cgXRHjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=82iyLWTmYx+yNWs7ttVRt43jOIGgroHIixHBIhcmEDw=;
	b=WbsWGElc69qAfk32LXxwiGzMDzaooo08zFVyZBYyK1j4P10Ohi4QMiVYJKdX4GCZQToU
	 BfSzE9FAqzTitk0WJgYGq9brrPc1/bpyzfNVkuZkr4abNuS7OOotRL8jwSxorzGmPoQ4r
	 n4SckdV2x3t8JXQL4Q1Py08TCA9G+m5SHVp5kLplkfcnKvmRfTQ+chybH2pRM7z+f80UE
	 0CTC7tH1W6z+fH1VTgVQqlDIjmdPJhdnaD/zLJ7oTeABSRtywjvlrYstn6MCd286UOcMr
	 D/u6Xqw3AcBXzJUCWEIOk6KF9dCmpfaR7Fhf3nMuu4iRMvA+CPhtSO3vwXw2CLZwtmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l2gT6MY5;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9953606A335
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 17:53:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9953606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l2gT6MY5
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so455765e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 09:53:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796666023; x=1797270823; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=82iyLWTmYx+yNWs7ttVRt43jOIGgroHIixHBIhcmEDw=;
        b=l2gT6MY5YyM9oJ2kgkaG/BpG1oo2vceaIMICmpfgUKP+E7gFxmfuZMTDiF+TolZxog
         y9L6UUwuxbkqq72c1dlUWtlUY26kVnZFAmlittI2+H0+hTVzGgms6+e9K9C94OUIEskF
         Hvel+bbJNUpgmvpvTPkgS3ZoGJyHCY2q7XU3yaLXynDxXt0Jrck2/Oyiz5lsL4X3BUqG
         eig8Nzy/qFo2jtYazMlkU0BOqy2Lka8qs+qrjYb4C6z5ANidn7R5ovLxIf2ECCO1HphE
         hmwcueQorAMQza8gPW/9SutwFXp841hnaOKOz2jrWxlXcP6G4G24vAdtCw8PWlH4qN9j
         K0pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666023; x=1797270823;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=82iyLWTmYx+yNWs7ttVRt43jOIGgroHIixHBIhcmEDw=;
        b=zYwQ35BodKy8JJhItMdsenSmsZTH7x9jeeBywgBL4j89GFU7qRGsffyhd9E88xRf72
         QUKFFGI6jvItv1xVfg2wXCweQfT5SyrclrJI3lk/dxVDgvpFfXAOg2UAOJ+IxjA4GtMy
         VPZECoDgC679SnP2clyx9KOueKuUX89YiGQ3U5+5XvEyv/pfnHPI/C7qlXp0eonmbksb
         4EpSWpIV3ne67fqSq70v5u4B027Yly9XrnLap8yiv3ajh/8l9ESe191zh1/S8SmG7pXO
         8/JNiivx54RPw4co28+HWukCWPn3Wi4C8YhCvpMatWZmeo+V6gfb5ujUtT0F7UjiyDO2
         DJ7Q==
X-Forwarded-Encrypted: i=1; AL+hErEbNPW0uDhwQwdNXsPwvEflXnbpeI6YZdRIZQilA/250RG6TxqxoVwxM8EN4mfY5D/NLa8YoeULt4ZXz8M=@vger.kernel.org
X-Gm-Message-State: APuU4Z8kIFn/2sMkkxT8sag9Fs5UUKT2CWRxPBIWN7VMECk/p7k2ka/S
	BRm/mWfB5ZTdYHfzq1758IbaSwEij4/Ktf/PsUgcTZmwf3hqTyULFb39
X-Gm-Gg: AZFdTZdG/kKCvhbe+CtACgG3cA8dP/yCL9B4pBj0HEktpKsNS9KxHfoYzrovXAYG45r
	8O2TpvZ+h8RCShgY6hv9lxoniZXGNe3uLIsASUfotfxT9rYtW3pjKTEBYlacmcPUhxTQJXpmv+K
	9ErDsw8gS6zHzaRUqFZuPH7TOB1nufUoWXtvAWg9AVfzAo0EZZigNvL+h1V1QXSqCFa7nLdtN4C
	pgFupbE1XOdzmHs4DjRz0HHmIu6mX20VgfS/dET2s6r44jDrR+DLpeYyU2ZUDujftWyqy8T71k3
	qEnz5tnMf9pYEehozlL+nV2NvENApo6UjXSS8FWCq5WuMaqPFSBOS+ug0aOiSXMG6I+3dqVziHo
	LFZHXmMhhhsb9FZ/6plPeU2addnBWzgeF7pqFEejgQINIMvOJo80GhMDg3XeHte3hZLzF5HEL1X
	Zu2I0Wrh7+/4t6eSMLE//gz0QPHKtloKS1UTrwqqHQDNKoLoQt54TUy3zrZGOPOQD+W4WOQGMZV
	Pp77xOGCnxnjHoL9dUxA+cMoNNbAbcDINDxpHPkbCGuWBGofwQVglUEbZ51aDP0EVpSBVHjabTw
	l52OGqZ34Gt/SD1Y60YbMjrKhYGmFE33SJ6E6A==
X-Received: by 2002:a05:600c:3b07:b0:4bb:b796:66f5 with SMTP id 5b1f17b1804b1-4bc06bae0b7mr6128905e9.6.1796666023120;
        Mon, 07 Dec 2026 09:53:43 -0800 (PST)
Received: from [192.168.66.14] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07131157sm108815e9.0.2026.12.07.09.53.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 09:53:42 -0800 (PST)
Message-ID: <e88482ec-e364-477d-b727-3242ee693051@gmail.com>
Date: Mon, 7 Dec 2026 18:53:37 +0100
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
From: Oarora Etimis <oaroraetimis@gmail.com>
Subject: Re: [PATCH v2 1/2] drm/vkms: Add drm_dev_enter/exit guards for
 hot-removable paths
To: sebastian.wick@redhat.com
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 louis.chauvet@bootlin.com, hamohammed.sa@gmail.com, simona@ffwll.ch,
 melissa.srw@gmail.com, maarten.lankhorst@linux.intel.com,
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com
References: <20261205001701.1125045-1-sebastian.wick@redhat.com>
 <20261205001701.1125045-2-sebastian.wick@redhat.com>
Content-Language: en-US
In-Reply-To: <20261205001701.1125045-2-sebastian.wick@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

composer lifecycle belongs to vkms, with the cleanup in
vkms_destroy(), not in the crc release path after a failed
drm_dev_enter().

vkms_wb_prepare_job() now takes struct drm_connector *
(cd9e27f464e7); please rebase.


Thanks,
Oarora Etimis
