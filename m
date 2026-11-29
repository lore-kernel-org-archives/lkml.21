Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795949275;
	b=pa0UFh7eaZ3aZu2frBla1G4WmLEtNqEu7uYLqggt/xlZyVynNhpayRFArMPHAljpwc5X
	 3QJuVo5bjDUvDDcWVie1VPIy3lvGsuqmeZtGXFs0oqLxfdN1/m4OjDFUrZu6imzD0t0xD
	 Hh+5P4WedApQRuSjiaiTqlkecSz9g4ZtqwuzsiloD9rMvypKqN3b07K1aq72ETQGjglTw
	 yeIlcgfiNLsGPO+JXbCbAgnIHq8eKmcYLC8ZeWV8QF0kg8JFMA5GByFB9o25DcNkKqfYj
	 YuGHcbH9wXCUd87T1gF4gX1QKVGotEZbnLz+JuCVGw+By0pnZfbsrrHtGTv2GcNqihQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795949275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=feG89iBHqn4vEGVkaWia700k6TUfC3QeFFCdIzcfItE=;
	b=etKAC8iAOc3A4DuMaxubcHPui2extAc5eHewxUjPumgC7bsH3kJotQzcg2jwTOyrSNs+
	 Znuxs5AzO+V6OCubm2rIGHVklkNDkuBtsSeSy+MPdvv+8XxCUELsxosS+t4mqLqto2vc/
	 SP095puxia/SssdcYHDfTUsOwo9BKINf9ndaPV3R1vCJVO8gMJ+md7wvuwztCEcvkqri8
	 TJ1GT/eXekvPFgl6hnGV87zAGdzByPmfFMkfnCQMKzuTQAw5K6qo2bzBe7ZVt7V1G+f/4
	 X5GskjIbfAUsYmjMq/xEH31VutN11MGWSrcH8JfTD/dfK7lP+cS9125wPjPUYEK80IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jF7I6vOb;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61D45606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 10:47:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61D45606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jF7I6vOb
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso95027225e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 02:47:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795949274; x=1796554074; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=feG89iBHqn4vEGVkaWia700k6TUfC3QeFFCdIzcfItE=;
        b=jF7I6vObpSARyPcc7GXQkfSePqjpVb2TqCe/GP9cPcwE5p4THj0mcgato9tvt2MBS5
         hOJPC/Ua8oZigGqUwZJLbfZxcKWTF+PGic7vbBmzpFYyZyzUIZobNXJ2AC+RPJgLET5U
         VJP2DVyzjoCBxH6mYf5CCgwXg5XihK74BpySG9Tfxd5G1blNLSbJ0eQ8ZKDNuo1bG/nW
         TP31FAv1CBtSQB5Rh1v1sTwyxQjXZ3wfITZ37N96TfBW1uqQ6E54Q1KAok2eUH89t08A
         tayUvybcBAUz45EH2EnBBMLTwuq6RtrZdUmNtrTCWgXhgUz6Z3SOmcacA35hDUNpwcPO
         PBBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795949274; x=1796554074;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=feG89iBHqn4vEGVkaWia700k6TUfC3QeFFCdIzcfItE=;
        b=YRGN+f09nzECfOfNGVES7IA9fhC1DWMhlajsKTLDGxP68LgjesK6KXZPrwAqADUO0r
         zqXc1ZN8ylmhy8o4T+ZjVu4tUO6vCn6xvK1tn/h61LT00fpNPu9z74KqPIWrXNMj83+j
         SAeEFdtq7oytVc4g0dQD1Fb218iWhyZylefhM2H5E7NGLOcBrVPiTrH89ubemHylqo0S
         JFvI/QlQKdJgAtoXlU+320IuAGwVb6/+TPbBB6UeVWlq9CeRX3kBaYU4IKYburRsVN1n
         x1pVk4cvksmtruJzgqALXxxwCxKaWcG6e8yjD2JJG7LoDiwNbUXyY0Iml7JT0qDYEyII
         Btcg==
X-Forwarded-Encrypted: i=1; AL+hErFmldqJUWoF3ud57P0S7B4PVo7r2wFZUs52gCnDXb6vvoKZDqw2E/QO+JzPWjyG8JJh7aXrqLtKSgUhkYI=@vger.kernel.org
X-Gm-Message-State: APuU4Z85DnW3ahmz0o0VqJogIrJd/h8yiI+TEWNeG/Bif1VWjEFx3P9G
	DeQAs3xPh5XBBR55FDcFEgBiYkhv11k6jlkG6NVYE5/06vu1c9ELdSClSIc0Qw==
X-Gm-Gg: AZFdTZeuzeVqZNrXcNxwDzSRJkef2qnFMWOiHy/h/ym1sCUJUFAqWAGHqOw7nVJYmYZ
	iTDK/l3cZWr7+KQsvmhJFtDys5OlN98FiHDjJzrqHfOovejk2Q4/hiEoWGFMYmA+KgCmRpGF0Ov
	umHKUMcBPX6iBsy9exRncaT3Al2Q7UGFJo+niWC2ys9d5WPMQno048B1RjrPSnQ2QW9qfAwWblV
	sUFyPQBg2I9qZKOXQGAUBVgi5D+ehRi7PSYDXpkvGUb5JRrJ7W6vdgKLPg9/s046L0OnwfIAc8W
	oRVv/vBV5wZlpD/witgo6PFoK+v9SqSZsTOqUqVmz5byWByyQ5R712Q7B5aiDZL5ldV2Qmj3FNx
	kCOlly29RgDD5qT1lF6JBC1JWtdaq3lpcnNz2MvGhj9MMlsbC5kjuVdSll+cHAjpWAZA9Xkgo09
	O0br/qiJFQb2uWKZXjlYZ5N9HQkJKcYFLMJW0EXOnVM7a9hdX9s+BrE6v3J405w8K7J2uaAbEsw
	vpO9NtgOYbD7lzICXVVfDog78clZweHVS4fAsJ8qRaJKzoqdactWyK4wZ1MruOdusN5/Tb8rKCa
	0CTnqnmYH5jwbijcwZwBaYGmJtdxPJ8tcxsTQHiAeLfnep5CW181AGy3RAjeVMfSTa4vAx52ECJ
	kS5dQREYfN813lSv1iy7+Cu2sSB3Snop8CgieCsrbmglcqXUF3vHKjuB0CibhsNwx/Uvjsr6N
X-Received: by 2002:a05:600c:3b1d:b0:4bb:6991:2330 with SMTP id 5b1f17b1804b1-4bb8881a890mr622690555e9.22.1795949273714;
        Sun, 29 Nov 2026 02:47:53 -0800 (PST)
Received: from DESKTOP-0KSTGNI.localdomain ([156.213.214.110])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm941716655e9.10.2026.11.29.02.47.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 02:47:53 -0800 (PST)
From: Temitope obabi <obabitemitope765@gmail.com>
To: thierry.reding@kernel.org,
	mperttunen@nvidia.com
Cc: airlied@gmail.com,
	simona@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rostedt@goodmis.org,
	obabitemitope765@gmail.com
Subject: Re: [PATCH] gpu: host1x: Remove unused host1x_channel_release tracepoint
Date: Sun, 29 Nov 2026 12:46:42 +0200
Message-ID: <20261129104642.611-1-obabitemitope765@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261114162006.3673-1-obabitemitope765@gmail.com>
References: <20261114162006.3673-1-obabitemitope765@gmail.com>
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

A gentle ping on this patch. It removes the host1x_channel_release
tracepoint, which has no callers. Please let me know if you would like
any changes.

Thanks.
