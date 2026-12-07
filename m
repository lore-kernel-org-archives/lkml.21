Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659289;
	b=CKSZCpLhcy8gHb5zo8ALT45UnJq7xn9uu7iWL8GoVv8xFc30864XfNixTnzY23QdXWzs
	 yrfaOtHn/Y5A+zPrRXMgTDMW9JKjfWRf7u3HwWAh7MpHJ8xleWm5C+KT+fbwi9iddQd7r
	 4YWAdmaD9G7lkECNb/Pr0ja471XKO6lirVNjRTw+NEIxYrzYJ4gYivgnOUMVIQUiwBO+T
	 xUhMfSk9DrSg6kV6yRrOUyerQDpReP6EyYEqk335ByG4E20JrZ09PvuTlV2UrvOLylpEZ
	 soUI7ayUiid/4D+wvRQo34vOknF8t7UsGMsFklhpmwAInj0PgecMghxIWZlzxsFkQew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659289;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References;
	bh=+NXRV7eu382mwUaXwQe9NdDSRiJ+U1ERVmVgCMg94rQ=;
	b=mcq8yXbXLVLyy3/PeXZZJKG5l1z0lwyz8LKXhGZ/elhAar10zQb7XWng5E6/v9GKqIfM
	 HmnW7HayEk1biep8kMwqGRBTeKekRv6EhC2Qg+qIMNXz5HB96bszM8T/tpf6ObiiT6DjX
	 y9rjbWuq9b7bfhC80JMmcQYPsAWRDfdEQlLHPHySeWmPky7MLoEhv3l6TXcV3iD4p8xT5
	 usLzZLskjqVDau00cPErvzz4xN1LvDrsTBcrHjSVuYelN9sTRr7tYfyWPUp7lHEexEwGN
	 7h769pWPUR+W/kbNidv2M08oiMQ43CDNOFZEANST5gcYeNcigWGsbCbo2ZFn/1nDUkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GjE3EkJ7;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FF1A606A326
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:01:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FF1A606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GjE3EkJ7
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38190551625so4553310eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:01:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796659288; x=1797264088; darn=vger.kernel.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+NXRV7eu382mwUaXwQe9NdDSRiJ+U1ERVmVgCMg94rQ=;
        b=GjE3EkJ7oRMAYv1wIyvXHkDSELJc9nyp+PTD/tyDZviOdLal62GqPlrfsXzCAic+Mm
         sJnGYnYkm+8+KuKHeQ8VgklladHziMFTOzrX5rzdv6yRdw/YHeWs+LaOtUVHhZxFuwXA
         GMFVF3FwukzY+Eocad423Sr4CA+sT+1PYzdXteGWq7I8SjcWSEfzrRK4y4XsnsJOxUJ8
         5bpA8fLbt7ixdRqsPMNn9rLI5qELuavEnPst/etQPYZx26Kd+wpwpqtRKJbrxYTRReKm
         bK5RANhAPtKg5MLPtZgCcxmJz5v7giFeXTN40e3Syjn54Vk147lNZEaJZmDTJXxJVc9T
         mHTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659288; x=1797264088;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+NXRV7eu382mwUaXwQe9NdDSRiJ+U1ERVmVgCMg94rQ=;
        b=RA8vzDZL65m1QqGWHlDubKYhuUsjaXbbXJPeAvwNL1wzMWekRKzPuHYNCX8g4X5cZ5
         2RdDUx9eX3YVC/ywNt9tnJNNBJ4PeIe6o4kiC9HQHN+k+PfjP1O4cGHfN1iEhbkzb9Om
         8C+pvTXZb2eG6WG2JVQj+xOG/5Twy+aI7i1DF5E2jUJaIef22jv8XR7OxjadDWaH/Sc5
         mQyVF9cn6Us/a1BOHJ9mh/WHYN8HPB9rnd5T5mBY1gC2fum0XSKv9OS5JyCosZadtPh3
         QQXROI5ZQR8PUwAmymlZJfYQGFkZdbJM95xUr64SrlL1ahCzPaBQu5VUIIVBXuQD3OeV
         y0lQ==
X-Forwarded-Encrypted: i=1; AL+hErHOj7yoO2gWvktb9tjb68rNcUPmSS41yvO79Q8jEv3l5KiraJ9dj+jpYYbqCLtKPDBsoiYW9W6Kkww/W1I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQ6ZUp1e6/3GzbRv7TWgaQjxZg+Sn3HYIuBtQa580rr6cxBWVc
	OgKC/JnYVtFoLSdo3zQKTn9NvDa39mvOpc1kCsL4L20ZoiqjsGWR+yNczb3Khq+e
X-Gm-Gg: AZFdTZeUaUvJQoeyTawRU86JtHIS/IeyPQCRohREfUBHwlSLWtVFFmNgNOnTpD6d1Yt
	E/bg8UpDnBCVMHKCJPMiYHsTyQ6c8AoT+Ox2ykH8LFdhEhMQ+I6plRBKc2GKhqGN/2uRcf5cLKK
	LAvkf4Kjl68SsK5r3At4Ln2hLN6jMlb5Hg8p3uIZXn5q3EhlidGiWZw60ekEFQUdHGlbdwEldKV
	kDK0+f7qqKIkIJZcP49g95VLoAl7ls4RYlStLhtoAa7A/ro4FjqEQZAg2Hf2ssHxjhtSHH/C33G
	xENWpQI+cKIm3Vnb9WBKFFuV2QJSkXZwoYBiFvJASnzfpRebqaga3M4pCVV/0K3BV2YxJu8evtI
	j8Ig9lm+8BfDsIFNxhqwKY0P5ejgxHp5pmcSHXlpXAno3SfiAod6+m/XEzVsRmgNk3k1wIPpYHO
	N2qvVNGNl/fIIiFLT8WhxT7kR+AO+lRwJBWjEenf0nwjrmD+vM+JEp8CQ8YpJbt2GtS3OBVdOI4
	O9A5u8CbGiF1rr30VZOc47vveEDB+7BMvfQ/t4FoOFpp3x2NDMM5vwmOd14vq/9QWLNf92xBeev
	hczmloWt4OYLjq0r3SFAmM9SzGs=
X-Received: by 2002:a05:7300:430b:b0:386:b7d0:adb3 with SMTP id 5a478bee46e88-387521e1bcemr15389797eec.30.1796659288220;
        Mon, 07 Dec 2026 08:01:28 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm66980268eec.10.2026.12.07.08.01.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:01:27 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Gautam Menghani <gautam@linux.ibm.com>, maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, sshegde@linux.ibm.com, atrajeev@linux.ibm.com
Cc: linuxppc-dev@lists.ozlabs.org, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] powerpc/trace: Print hcall names instead of opcode
In-Reply-To: <20261203133921.1080661-1-gautam@linux.ibm.com>
Date: Mon, 07 Dec 2026 21:30:16 +0530
Message-ID: <qzftulm7.ritesh.list@gmail.com>
References: <20261203133921.1080661-1-gautam@linux.ibm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

Gautam Menghani <gautam@linux.ibm.com> writes:

> The tracepoints for hcall entry/exit currently dump the numeric opcode,
> which is hard to decipher.
>
>  # perf record -e powerpc:hcall_entry -e powerpc:hcall_exit -a sleep 2
>  # perf script | head -n 2
>  qemu 909223 [009] 410908.006287: powerpc:hcall_entry: opcode=1136
>  qemu 909223 [009] 410908.006345: powerpc:hcall_entry: opcode=1148
>
> Introduce a single mapping that can be used by powerpc:hcall_{entry/exit}
> and kvm_hv:kvm_hcall_{enter/exit} tracepoints to print hcall names.
>
>  # perf record -e powerpc:hcall_entry -e powerpc:hcall_exit -a sleep 2
>  # perf script | head -n 2
>  swapper 0 [054] 921.499724: powerpc:hcall_entry: opcode=H_RTAS
>  swapper 0 [054] 921.499742: powerpc:hcall_exit: opcode=H_RTAS retval=0
>
> Signed-off-by: Gautam Menghani <gautam@linux.ibm.com>


Looks good to me. Please feel free to add:

Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>

> ---
> v2:
> 1. Use a macro with stringify preprocessor directive (Shrikanth)

That made it look cleaner.

