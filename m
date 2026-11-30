Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796060421;
	b=f7nqMtRBbGky9DtjzNwgrFlMMbtaTWqPrMoQUBYnYama4IgPMDwqZ0vB5onQZ+COnBzm
	 LWpUC6TaIS5iKJ9ZVsPaG206mMu9YlpuS4NIL17GmvTIEmuZJwpzP0+X/1hynLJi3dMcf
	 t7QfHrwW80dL1SwwSiSVoFsrgxoNFTkV4HaR6/ynIn4oy4CCaucxWVLfxEfCjrdig4NeQ
	 18ufi1qcB6AtzT8E200ZgJBiMlI2q2y78ZtNqJQcQ06k68gabx8k8S3m+C/O09U9rcwni
	 sw5LLvJF1HmMNHUi/VYZKm+IW5ITKbSBlUF+kZvfb4krH+1ihMnaVXucdpHikTgMIgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NXMBCJvIwY7sUtYl4UPlAIFgSLGSkMC+d4cfM06JQM4=;
	b=APz5fZqDSsGg2OWMxNAmy+mGkF/JTFMmeiw1uwG8kUbbvUI/x+qqmg5MttQJqXNR66fm
	 ap8Pg57GOvFcHDna80TLbJym/PuHm/eJ5dYhklOYbTBafQySBTZA4J96DTwPjM1lxpbYA
	 29lpYDkV/J1tQGUSn4wqiqKdrcwqEEOvItgnBEmyIpE/irfnacXGAkKK/5+jUpnuP/cF+
	 b5RRnP5CitYgNV/1BZq91y0wBaaExAlLsd2W0hSdNz+lLxDDuJcKDSYrgrxchrrVstLJz
	 gprXT7Q7uY7nJ+L51bOgz5gMwvStS8JuR6FWTlxNXJzrhvfJGWs0DqQzABz+BeQtSxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kb6dZRSC;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49BA0606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:40:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49BA0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kb6dZRSC
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-5495d549924so112986871cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:40:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796060420; x=1796665220; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NXMBCJvIwY7sUtYl4UPlAIFgSLGSkMC+d4cfM06JQM4=;
        b=kb6dZRSC0rY3nQfUUro7uotAB39OrWvfLVGUMWsmmtJbO2HCW0FGahmCeYlwvuBAyN
         Z2c+u9ZdOxZXBvVryZFfhrW+UK3J8lYfirXFUDu6muKESjRzG9d7as+VeRr/WuU+f3Yh
         lOpgcO1iaWeU4BCn9mtGcv3fGwIgNp/+8ulDJnrS5PMV3rj1qFD85KLQMJzfVP/lSomN
         Sg2/KmyUI7ctK+2Im4bNjOk+nsFIYMObAGQbg+fMVCWX/Ou3L2q8kSeJGBfxEcsh2LU8
         rEo3qnOS6iwf6G3LVW4zkzMtx8qAz2GX5Yt5xxVNkWObuaPdNG22o/qjJGq+wl31cT2R
         J7pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060420; x=1796665220;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NXMBCJvIwY7sUtYl4UPlAIFgSLGSkMC+d4cfM06JQM4=;
        b=iP7NnPGdq/BkaNyllLNA/XGpgbliwjOTfNud/gi1pBRPoHCdtFPHJ0vOwun1KoQONB
         OhNceUsdoiz6uPJAqo8IYm3FnPzI/tLtSm/4srjGte5vFHfDAuI4uwpg+2SNKL3mUhGV
         DqKQkLRgfvJu+lPvD/hwpEQWCPumRBJ+EEKkpZBZQgd2KFYW8W9DtJG48A7spaqugiv9
         X5cLDsh7vvqMcA6XrQqJzDvmtdSjMZqwEpWJES/nNCZ0sbDBCe2Z+FZ3HaH8IEvFnHtf
         trPmWzeppugX03gXk4L+cbo5hEUD/1ArxBjerbP74UjMLO2ZA5X1EgBExHFT0XlphllV
         HbRg==
X-Forwarded-Encrypted: i=1; AL+hErG+gpAKzF3zkVAwIIdMCzcAW1u8mE/ffqPxfG13+8WOnpdNRUNmIY5MhTV6YLTralnJX09R4bS/E4qW2z4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+B5gXrtkoOTH+csDCNp75aTlF4W70d9i8xnajYmhU5enBJm6wd
	2GO0pINxqLcsR8QmJwd3V5t14qQvQResSg5fE/q802sYr3X1yaPFVaZB
X-Gm-Gg: AZFdTZeGquCWXQ3Ika+VhKtbGsJm44Er8lh5by90RrjutsFDRaqFY7qn06GU3siJXhf
	dnsU9ErTR1OadelkJs/CZvR3zIRiyRshPqvumkvj4wHvN23NUqAT1JkXJGdPF6BOGZ7N38bg7rM
	VjS6nKMPU2tiYKFhNQmY2GkRG27iW7ght+8sy+ark7oO689g3agP7O55Qyhkrn206fTIbzWqIOa
	t91za6fRtBrvzxTysOe3RIfDX2LByEPQRenI59tDiDBJ5zlmB+WsM5shbgxpcTLkmCmiC+qAXhn
	KF25eeZsQf3U6qw3JC3E+j5KgLub+yTwkwi9zjXP/ym6hlNtBTqv2uhFPe4ofz28eAv62YwgBTD
	bRv/DcZSQIvuzk/bkTDkBJGjAwhAUrJMvp2VB08fWTa2Sk8AHOkrsTrReeJyNh/yE0nq5tSiLod
	gY8wSIdPKHRG25QbLyE5bi8tsmeYoHh7bQUgEXguV9PGEfShHCsmUoT6fpj22ErQ+5MZSQ4Q7Tx
	HM+pfI60OgwNsasr3p08Ne3g+ZjmxElGROJiIkrqu1Iv0Rfe14sMQmiEcbU9YTXCPlGqQHPl4Hm
	CsK83/gLqhjZNC8umDmxRklLmfLSrHtZrFI5K864ICm6bR/lQPJ2cTAfGnbNHBDqBlQCiiB0Dtq
	MzZ6u
X-Received: by 2002:a05:622a:4d93:b0:55d:324a:81f9 with SMTP id d75a77b69052e-55d76a194a2mr674637341cf.41.1796060420029;
        Mon, 30 Nov 2026 09:40:20 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55dc8895beesm110018021cf.11.2026.11.30.09.40.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:40:19 -0800 (PST)
Date: Mon, 30 Nov 2026 20:40:17 +0300
Message-ID: <9703937a63f083eedc4b9cb15231f32d.ndokutovich@gmail.com>
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: David Hildenbrand <david@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3] selftests/mm: skip tests when FOLL_FORCE writes are denied
In-Reply-To: <d525bd1b-8fe3-4ae1-a878-070a51c7df55@kernel.org>
References: <20261129040025.37113-1-ndokutovich@gmail.com>
 <d525bd1b-8fe3-4ae1-a878-070a51c7df55@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Thanks, v3 uses bool proc_mem_force_write_allowed(void) and caches the
decisive probe results internally:

https://lore.kernel.org/all/20261130173950.41003-1-ndokutovich@gmail.com/
