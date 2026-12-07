Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796603468;
	b=4/eWufwfhOcxgUxvJEMn0uSMboD3nXsAjiS777dwjDWBaG7DmlqTILgsbjCPnh88J2gS
	 mlTzhdF4bx53tfq26YDNAa84MZaB3jCdFXHV3MMZwJWEw0mrpfp2b8CslRLzGpHqvUq0L
	 gC2+OtfexJ1tedJxcjtlDXflaffDaM2aIYyruALRPzk7Z0xY8nGcN2Jjh3wHM9oIUaN+2
	 f6byOBX54SPmoGfcFmOu6sFdFHbPl6hOtzScbhSa0gG2bLyjMRFLRXY1pmvCmqV4kSn+j
	 JRoiyssJ9g7Z7EaLpeREVtgoaRPGdv/WxrZ1ZD5tKJrsT78CyUA/pDL2U9egVZzPEBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796603468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2zH5F14XA7sfjXvXirnO1iwrvqi7lv3xnyjaD0YPAvM=;
	b=Hq4BXJSou9PQCxX7AzILIneZX1goJJSxS8EaM+kaMKiCeGcjXZeQqZznLykbhqQPc2Ah
	 GgO5oSP/4TVQGC30TcNMMopScwd8O6Ps9B/58dxGsxd3itjDSyyHWyUaIp+RvQckRoqJl
	 PDYgvmKfKoUyvnwIieT4BI4I7h97Qqy7zRWlRpYGR99ywYWz3hEO2NWw1Q9o+5ocBx8Jl
	 8rOfL0OaCA3zZOLulq3UmKCvgk50fbDosCw9QSY2tOs5QpYP2c6XsZQJSjT7iSbiPAc5J
	 8310WriKYCnqRIqM8BMwYKjfNRVuEcRxuz9MTODlb8+/LnDToDknfvXX96UIQBKjQNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jjdev.com;
	spf=none smtp.mailfrom=jjdev.com;
	dkim=pass header.d=jjdev-com.20260707.gappssmtp.com header.i=@jjdev-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KjA3ayxG;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07389606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 00:31:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07389606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jjdev.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=jjdev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jjdev-com.20260707.gappssmtp.com header.i=@jjdev-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KjA3ayxG
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386d1859e1cso2698999eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 16:31:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jjdev-com.20260707.gappssmtp.com; s=20260707; t=1796603466; x=1797208266; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2zH5F14XA7sfjXvXirnO1iwrvqi7lv3xnyjaD0YPAvM=;
        b=KjA3ayxGIxN8yoOqDpGnjyEgElYYRKO3CeRU3W5C8QCxULgSqNS3S2IuflSMveFY8r
         IijQM54Asn5RCjtcSS/pPiH8UWe17qtM9wx58oGcaIsp1PLH28rHHTSb8PYRcraaNPk9
         3enjtiANzr+Zhrp8CXJcONzisUIanPYN7d26ExS+lde2IOIxNesRNfFIxS/+XBIo6uqJ
         nn0e6CFDcT+QG5+H0Bam8juvkpSdWYukAEspMwfVBoA3Pkq9B/JPAPqU8qs0YpRq5Ynm
         J5IY5gfP1mSPDA5oDH2LbXToel0T1rAmUrO3P6L66ojUJyKJLn3h6X6QB8LVEJ05kRMy
         7AUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796603466; x=1797208266;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2zH5F14XA7sfjXvXirnO1iwrvqi7lv3xnyjaD0YPAvM=;
        b=ECIuM1gc8GxG4u0hVc54eHR5m1k4sROXLNC+gXUfR6ICcfQG/DXGRjIlfZjWpCUZoI
         cHEquhDGL7DuJUldD7T6e4HmsYG8+8GfBJnHyZQvXo4Q8KX5V21+VZJBroqg3MaKfz08
         EquFMk696n6bPWDdYfRDt1NFvChxm1MCbv74ofDkGhlopkZ4ZaAJ81h/0WkqjhdQF1Ms
         RetP1U0EAOCK8RmfnltPUiU+UF4BD/6ICgEvu8cG4uzmxHMlMUVvAVv7qSK/MeK2rsXF
         pokt4oWSb+z7Fj0pBpd0Yz+FWzErRDGeFPUUUXYADFTQ8QEQmVVqVjX6d0974sifhOlU
         886Q==
X-Forwarded-Encrypted: i=1; AL+hErEkho8jlpsU8VVHycYI3BCBF28EKcGNeGEqDr0QxXyqwIDyUkeimuTzkD0smi4Ok+shwM6OIjSCmsIdLC8=@vger.kernel.org
X-Gm-Message-State: AB4q+uENkrKwIRouq/YtYV2XC85KIZT9qefR7NLlbk+erVWq+Em8Vmoc
	PM8WlkFjoIulB/7OHpQA/A290mN5B9iSeS08JF7UpQZe4BMzh9VuAcZDnM4lU2ff8hN/yzwJ0dd
	w17+T1N4jA5k=
X-Gm-Gg: AZFdTZdD2pIUPTxrzfyk9vUmmGOEW8Xp+CUopBPKi9SRIix4TPqigKuWPUAkOhVqhYm
	gGNStRjzAj92lQdwHpDuMnqJ1jn6w1xklOmI4M2iiE9jl67b3gSgjDr8aAfpORLFMbN3QhLrXMg
	satjZJa/BfTCaAbGKhPuXjBpyD///A9vd5axaGwjjtZOznIzUyJ/VazrSbB7L4Q3cZVxXLMMueA
	KI1jNqXZZJTYvvoKnoVMScEPsoXYs9MPKWQxdVNbpVvzVVE8yPPMKDoRmyulBhU3NF0Q/YQXa0H
	9FSwz3EGr/UtADoocUZoZ/OgGNMtwyDNnCzsUInBT+TzalTzyH5qchvk88d7oWERXubfcMKmK/o
	kphE6PLkaKpKN3X3q4WwKJCbWWBweJpaFq1mxm+aIUtmSxT1GO7GcDnp1dEwoInevl1Pik7d0Pu
	dZMujxSPatUjl0PeX0Cz6I7A/pgFis1hUt+JXIsBPulUZ68hYU89T1pdMoUYo2is9xarlCqYJa7
	vQkhHZCUdkV0zH6kqp0zPCpGvHI62+IF9YcRxtu+K3VqLE5HUjeu3AJfEGb+j4ycU6IgKRTflhL
	SrTbxkRDOqWksm+UO3i4J/ytOu1Fj6GjfdGvaK+4MU3dBGSpaHbeX591AyfX7Dmly/T5+ZreJfD
	mmdO0TojWUlAVADKgCX8bZeM8vYulrZshXc1uUf7JJAv4TQ==
X-Received: by 2002:a05:693c:811a:b0:381:5fe2:a079 with SMTP id 5a478bee46e88-38751fc26femr8963523eec.1.1796603466054;
        Sun, 06 Dec 2026 16:31:06 -0800 (PST)
Received: from jjbox.local.ftr ([47.154.8.102])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224312fsm36238065eec.26.2026.12.06.16.31.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 16:31:05 -0800 (PST)
From: John de la Garza <john@jjdev.com>
To: lkundrak@v3.sk
Cc: johannes@sipsolutions.net,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	John de la Garza <john@jjdev.com>
Subject: Re: [PATCH] zd1211rw/mac: Fix out-of-bounds upon RX when unassociated
Date: Sun,  6 Dec 2026 16:28:26 -0800
Message-ID: <20261207002826.54290-1-john@jjdev.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260415170810.1809398-1-lkundrak@v3.sk>
References: <20260415170810.1809398-1-lkundrak@v3.sk>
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

On Wed, Apr 15, 2026 at 07:08:10PM +0200, Lubomir Rintel wrote:
> Upon plugging the adapter, UBSAN complains about an out of bounds read:

Tested on a ZD1211B (0ace:1215), arm64. Without the patch UBSAN reports
index -1 at zd_mac.c:1058 on plug-in. Patch fixes it.

Tested-by: John de la Garza <john@jjdev.com>
