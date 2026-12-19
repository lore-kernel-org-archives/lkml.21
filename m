Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797672596;
	b=2wVJAT09ZvuhoOHR9B//KBARy+nogXRjoUm649XYe5mzTP6MxoQGLhq7n7ZdyZpEXcpl
	 J4VQMyx0zoOQo+PhX/JYPI9mrzBg3SJRUJWf6BrH9QgjHjr6poAokZbP1d39i8yGAkvHq
	 MNRy1SyV4gN8mFfbeR9jPXXZksfmysW4vv+syKvw2/zEvwRjEDgIg0JrhOnB5sqRp7moV
	 M4lc+XdmnxvKLyXQt7wIVxSSfGr5QXIjMr57TqmvyuoKk/iToJmb6rWSVFw9IHVzKWy5Y
	 y7BKrkCwB1r51JP7yoeUC8NHi0jEvtvBUt+qUz5mNcea002Uxw+Mea7Mqkrra2tgPLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797672596;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=bhHv8qz7uJroSLSnuYLOtPF5SBHU8aUTLguBfj1qQvE=;
	b=0CCdzsBbxRLQ4CnPJAJfOKWp3t5c0IogbvKZmeJ6ZLmFWs0AAWTSRUeICd5lDujVbwuQ
	 Z6tiwD2FnevUUI87OcglRT0uZ2M4qFw+z5i/0lcRBn07lx4Jmq64U/g+Zr8keLk0j7vyo
	 dqxCbhBSh21nuG4bY8zpr4ZPJjFiWGMmmYvBMinKR36QYLe4N04ki/VfD7cADVelHoJ3K
	 H4tlRuh75+qZcBbfu53QMfzgs0GL0GHW6Pb4HhA7ualC5ZmqhNVM5iV5YIHhECLJxuYND
	 fW9luz6JYqmuTODjoRgx9BQOJ2KQY9AsVNgRnvj1repMNnH6kzPf7pf6C1IBcm/iauQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DFA7606A331
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 09:29:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DFA7606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so26761495e9.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 01:29:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797672595; x=1798277395;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bhHv8qz7uJroSLSnuYLOtPF5SBHU8aUTLguBfj1qQvE=;
        b=Resxfqvr/o2aKxbx61+OlxIq6esAgQgyDMADAr7y+qaME1HGHoYPjNnL+YxgLsDJwd
         zU+Xi+yLYafEBAMpIXzL+fqyqY4F8VFDjuiZ4Yr/YA4HRu71IzD8i0jZBmso1UwngCoP
         bBZzQ2shFamEt7/Qve07pfO21kIK1Ta2IoDscFKW5OTEfrUlBLbcHaE5KSECE7zsKO/8
         xwU93JbF71gpm/ntl4P395MgbsV507FH2CxOpgoGDhmnvCgaQFLi/clGT2xCv742EB/b
         5mPVLsgjwggAhbUvxVC0/USky/9TEArxqkFkx7IHaarze7q0f1eDNZVzAMroPjmzNfJu
         iDcg==
X-Forwarded-Encrypted: i=1; AL+hErEJo7Z7BzPZrGNR0tSQEJCpa+lXmXoBIOUcufy2qBOZ8nGoe1k2nNzSE7ItbxDnQAiIc1MvSAPTxu7yQ+M=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9EIdEQDajEH0dZGPtbsPT4N63482LVX+TV6GVDMsMB08vZ8EB
	OIMuCVyzh1vh88xYns9WF5EOJk7Sn8tREVQsRdzKraJ02Q3FQjI1jNCt
X-Gm-Gg: AZFdTZetnJi3D08eiy+Hluxqy2Vk6uRVAZEJwLfWLtzUXVJqFR3MgnB+1IjxgyBGjwh
	uAzDNFT3D6Y94qNGqE3QGBPElKVo9uifAtPzE6Jio5D62pgAqFkdJtCyIHDB4jkcs2Yyul49Oqu
	bEwD6vHsYHcQdRn5iJa4c3Se4T4eEOliVYraX8Fu/00XYiR28+RpDBnKXk0ojH3JfyNoQzgvCw9
	d+8QAz351du9YZonBGkK5xryQYDSfMvJjGGEJoCAyo4icY+dO3C957qmLrwb3+YMw6SZ6Hiqcat
	a/xe2+MW/B/syAJs4cRDllMdGwnV6eREBPBFtZz9jvNxHyiGPnFI5n0JMqEnUuYg4eOK3ZGnkDN
	hLR7Bzg1SMErPVtlXQiIUfshQzfwfs/bSaEUjxeoUNi8x+QGwox9od2zeS4DtCpOH3NlEow9Vqe
	CqxyDphmr5hFIhvCbQdl8LqDgw/8Dk71Bj0dMep1+9UAw8ArrLiMBPL/5leGuEFSz1LWvPhogbn
	ExmyBb2NkVuAlPo6M+muipm4tHptdDsKoT7aOweQYaTAYapNYJVvP7nAVO4vMUv2FCwXA7aEiQi
	yjRIAqPz9yBoy7R1QqkZrUE4cxKGdYDlqOjm/NHBfJtTAQEuWFXcb741snI/l2TLNCyZaOS/dSw
	Cv+YrM2sAcY2mSJj0FqkyyYJsNuVzBZVQvDXntLQ9m3A8bQ==
X-Received: by 2002:a05:600c:c173:b0:4bd:7f34:689d with SMTP id 5b1f17b1804b1-4bdb28ce614mr13374545e9.25.1797672594582;
        Sat, 19 Dec 2026 01:29:54 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46fbcbdsm48135655e9.4.2026.12.19.01.29.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 01:29:53 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Ronald Claveau <linux-kernel-dev@aliel.fr>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Kevin Hilman <khilman@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jian Hu <jian.hu@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFT v3 01/11] clk: meson: g12a: fix hdmi_pll_dco fractional width
Date: Sat, 19 Dec 2026 09:29:50 +0000
Message-ID: <20261219092950.916116-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217-aml_pll_clock-v3-1-a4a73d5a8d9a@aliel.fr>
References: <20261217-aml_pll_clock-v3-0-a4a73d5a8d9a@aliel.fr> <20261217-aml_pll_clock-v3-1-a4a73d5a8d9a@aliel.fr>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Ronald,

On 17/12/26 19:23, Ronald Claveau wrote:
> Fix the fractional parameter width of g12a_hdmi_pll_dco to 17 bits.

Tested on a Khadas VIM3 (G12B), HDMI at 1920x1080@60 (pixel clock
154.190 MHz).

Without this patch (Armbian 6.18.65 kernel), clk_summary shows
hdmi_pll_dco at 3095599732 Hz and cts_encp at 154779987 Hz, but the
clock measurer reads encp at 154.19 MHz. With this patch, clk_summary
shows hdmi_pll_dco at 3083799866 Hz and cts_encp at 154189994 Hz,
which matches the mode and the measurer.

Tested-by: Lucas Tanure <tanure@linux.com>

Thanks,
Lucas
