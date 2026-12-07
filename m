Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649157;
	b=hLlwLPv1H3Z5xLgRNlu7PdCeXf7mQINJE3WhmhxiG8Ccs70kmeysVC9GjHPMmzBytoJS
	 NqFMF7DQFRsGrDpXUGqYkTK0fHNsCIWO+5lI3tpHvKqJSGArCOyAilfI87Rja8gnh/x56
	 RTGnblYx+7+Sty5dNJra7uAf+0i86xJf848qTZeIhY1wF6Zr1fX5qeFV0rC97B7MCJcrc
	 ev0mZoDTHW6pSMzw+yD/7rnyxvkQ5ROqV2FkFzUahkQTY2GV1x8HOMKcVWuTVr3mk5DO7
	 xKERJgnk3jREnjKPoBLnD+HgKyv/NfWhiwq3MbYzNSgU2rnppVsrR2ppdoZc4U7wUog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c9AMf0yAWDYuuZKt/Vj+pE2yQiCSnX5pruImmVvxCZo=;
	b=nCcyR7In3LarRyIqdTel/Jxv1WVGEBAwo8VoenzffHZan7rkYJ2CA1UjUCSCUFJpmsMQ
	 pSIvuYpBISEeSZ51uOIaQeeZ/sUHF00PgRia+DBBCJZJHRTcv2oGZtJ+KQHL4N8MXsDXF
	 iouOErlnYt3hrRAoeJRsPRAmrtT/sQOqoEXpCPDGDB9Ifw9W+84CsCP5wa4BA3S6e7ys/
	 pTVqtOT3oDQnlfkWenPbF6N+ilINbs5+7rWMKkpth598nmjfrE29lcaTdIj/S+WWhvX2Q
	 qgfPFpH+Xe6z+j/G8jqBAgTsBebxop//v22nmQPNQKHwK6aIvvwnUxoiIyGLFydmXPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=WjueCtxs;
	arc=none smtp.remote-ip=74.125.82.100
Received: from mail-dl1-f100.google.com (mail-dl1-f100.google.com [74.125.82.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86702606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:12:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86702606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=WjueCtxs
Received: by mail-dl1-f100.google.com with SMTP id a92af1059eb24-1b5d5df1f13so3916483c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 05:12:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1796649155; x=1797253955; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c9AMf0yAWDYuuZKt/Vj+pE2yQiCSnX5pruImmVvxCZo=;
        b=WjueCtxswmXAzEhEQqWPnFfTXuiWw6V57e+43c/n8nrTkIcXTW9TkXJ4Txad7SVhx7
         OHR9CsBYwtYh01m6GoxpiKOqLxtRBUb1Dwdxtb47hsuvmBi6nzlBQMXVb77YqdWvYpHY
         IUAtl7kA1owuweKpcRYgdkTUTtjhqSwQt5YjIS4cZ0kRlrsz2HEsXYYkKsj0BdvQLzp/
         TpvfzIhyjMcaNcclb8jk9fWpu3vZXML66MNm1aWSi7D4/9p/zoGyD8tz/k1WrqNb1TJH
         O0SuwzbSO7LfxokpM6+MtLNl0nZUH1BOxi5YrqQCDRHoiIVrOdHGFcjKHzosh7ecRuGz
         T6Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796649155; x=1797253955;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c9AMf0yAWDYuuZKt/Vj+pE2yQiCSnX5pruImmVvxCZo=;
        b=nmByILw/X8KFGfecdCL4r1RHazlFs9lr2pGDhi8RYVn0Oa2r9xdT3TS68OZshMB+7Z
         +VmGi/rM9dshEENxxTsl/7tipbXj886WqsXqbOAa1OueOjodv6i7mrKhRjRaEhyGpKWQ
         qHq+3PsNGDY0AC9DRKipoI8Nk67mceMf/dSgdqRcXSD1H9NLh6V4r8nIkx3XbP7pEZ1+
         DvaggfYXw8TSsNrFXyUR3KsyHA8oNj5Y9fCCRUmVFjR0lHTdWElNMCxyxOeO1292RJ2Q
         NzVW5SZEcpiHbaaFIFWAzCvrHlOX7q4TB/+BeaEJqigVJiHoiQns6DNLLIfl257pyva5
         4Z8g==
X-Forwarded-Encrypted: i=1; AL+hErE/BGNrbAUFrCCCmKUUP7RzQC2VkQE4GiYHuj/7K6YD0j1fBVUJ7CuvO2S3/yQCdSbCD0hB6YiWxeZ30JY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8TdaCDlKm4PXHLoGEZU8U4jGyqR1aVAen3Slg6JD/SMxI6by9G
	+GilbEd6x2D9HDW1IbAHFKYNfRIVw0YSVQBfnfIxJLskvkpGPK1KlQEkJ/WE/YQxL929ejWVWFD
	rLkCKbXE9o3BJz0HHFQipf3nUZqGtfY8Mu0ZZ
X-Gm-Gg: AZFdTZe1U8Hn76BkCeiKNrGmFtcoZdjKQa3AkLSI9gtWxdkSQMXKk2Yg38H/saGsiqq
	ejxeEhnSRyvgcEDZEXddAw+ZqBiqxKnW9snfxauuogriwnkUidXPoi16No16zxN6UHP2sb09cld
	JwwIeuLkuafGTfErSeYIEOB3y2onvtBqa+zDk9riwg5b/qzPIYNTRDrp2zm3NK3VwZCmmP9PcjM
	N7rOqCa2VyiaFElI6IbJDzYXcclDp4UugO9IDFzkycK6G8l5CybfJt/xI4Lt2xUvt5BPAHXlXqQ
	VnJ7DZQmlPz8swLtwETMgtWGG+D1l8eC/wHK/ghxGi9tGB2Zy/VTVlLWmjDaEaI+SuXQToqFXap
	vn7Uese6ua9dyZTpjF+SfYE50P891EzpibKDb0N4=
X-Received: by 2002:a05:7022:294:20b0:1b5:3417:9bc9 with SMTP id a92af1059eb24-1b5d7233662mr9994541c88.26.1796649155530;
        Mon, 07 Dec 2026 05:12:35 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.129])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-3875223453asm1753619eec.29.2026.12.07.05.12.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:12:35 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id D98CB3400DA;
	Mon,  7 Dec 2026 05:12:04 -0800 (PST)
From: Tim Menninger <tmenninger@everpuredata.com>
To: hangbin.liu@linux.dev
Cc: netdev@vger.kernel.org,
	dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] selftests: fib_nexthops: Reset rc before the no valid neighbor tests
Date: Mon,  7 Dec 2026 13:12:04 +0000
Message-ID: <20261207131204.1535284-1-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axZyHMpvjvy_9WuA@fedora>
References: <axZyHMpvjvy_9WuA@fedora>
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

Hi Hangbin,

> Each run_cmd will reset "rc". The later checking only make sure the
> system works good.

You're right. This patch can be dropped. Sorry for the spam.

Tim
