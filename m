Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798536520;
	b=F/wtwGrhfTWy/Ns9ke3wE/FCYY5qGHs2RM0N+NeTaX1WFaU4KoIR3gSZhatjb1DGkaJZ
	 zVu8iBQ+7JiCRS3pr4jLD2qtsh+q5X0g88aeTsWL5B/GJqSrcXs6qEXjDOG6lEn6rB7nt
	 NstryP7JLO3dJGHs1FcaMNNWaCf63Iv5U2+mYStkvnej7c2Mtv6H8ii7hDxdVY3Gmjapa
	 /cdR2E/E+jwwpXd9nnbgvkf0niYtfuioZyNPrFzP6sfAkAhh9OTNp1m/Znqg0C07vJCPZ
	 DoGUCEgLfo0nozAgCIgkevzaLp9faW7i+x6qcEXqK0rcBsLk3eFLQCjYgwHDU52wPkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798536520;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=u59OIhBeDepl1gRm31j3fAB/JULXd/4hkmWFheu0yHM=;
	b=BTwovuaKkQEaaiOpB7s9fdpDdrgP6SVyz8nzMU1sfT0OVj6sQ4SvKgwVJn31vOvKPkit
	 SnL0nLrjkzZJgDdFHtztbetWKXcomqlPq1pdvO4tNYAbbXoCq/whqPMm26+XgAFW3UkRO
	 mUjYHP7WIMvWHJymMjaqYdJpnPvnma37hXFo8B3UCGcXtqqGFifcZzGJ1ioV2NwasdR8G
	 t+ZmWyXgu98gfXOx2k20B+R3mu//GO8RDMFT5+TWD1M3/bIB0ttFLsefX0zuD1w6DucFr
	 4sxycp+D1fVcV2/k0OQFuZoySRzgqqYbuaZMgjD9HgsHWl5PCxFpmFsZxcLU1uNH8hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="FPnZ/GfP";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=QjU8XUuD;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 819EA606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 09:28:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 819EA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FPnZ/GfP;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=QjU8XUuD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798536518;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=u59OIhBeDepl1gRm31j3fAB/JULXd/4hkmWFheu0yHM=;
	b=FPnZ/GfPxhBef6SxhQShGJUSqg3I0KNmjihQvh4shKosaHAJMBwL5KoSInN/pz8CPBc21b
	+3C4a52bU98zi8YHr881i9C1haP6g9uP4WBqu2TFRlvjow4J3LKqpc31bBgI4FqX2UgczW
	w5T9K4wuIPghLLAx2wPtyl6FGXm9Rq8=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-569-2wysbk8_PKKUPvx1DMsgiQ-1; Tue, 29 Dec 2026 09:28:36 +0000
X-MC-Unique: 2wysbk8_PKKUPvx1DMsgiQ-1
X-Mimecast-MFC-AGG-ID: 2wysbk8_PKKUPvx1DMsgiQ_1798536515
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4f16d2572d7so723833f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 01:28:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798536515; x=1799141315; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u59OIhBeDepl1gRm31j3fAB/JULXd/4hkmWFheu0yHM=;
        b=QjU8XUuDfFV5oqY7Yr8CdJ+r00iGq2QbyIR8myE8kWuK8vJ+i69ZPTRJyLF/iILEh4
         fTaeLl+rCdk7a+iKh8EgxSWwyZ4mDbLorUO6y4v7MUBpf5am5bynjGhhk1AxF2961/6C
         KuUe3Ps9MAWaTG/VIikzZsacp3eeX4DjK06gqHf9NlOONvc8g5KMQjv1lxrgfhPdWQCE
         ebwZELCPfcfY890IyptJPQ3I6KqSAEPx371fEk6T41S8H46I8j/O50lB7BOenrZwGLzk
         LEYgb/TQPOB/TCNN8kq8Ig2RO1ZAeKtHgkp6yKku8BezNh5fy8nW5V74QeUudv8QuVTb
         nUSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798536515; x=1799141315;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u59OIhBeDepl1gRm31j3fAB/JULXd/4hkmWFheu0yHM=;
        b=2FJQ6TaGL2l7pzJta5k2+QSS3Jdh4DYzFmFl9PolBSHufHayWLNjZQj5nmMuvLj6oT
         wGNwK1cZz2MZ8Yt1O009mpVVsIALnQM02+6/nhVm284DS6zXZjb9yr8dDVfIGzULlrO8
         8+a2I1tgTTaI5MJkhIZXG3aQUcpjnXLjWyR4+mbfMFBXpR5LxV1U1Fl2srba2KDPFnGE
         o0G23/sSdopRyZDgas4sQqQBZveNc44EJHlANJXakQhh77KZOoanHy7PxbZ/16kEbO/d
         /L90csbG+wWgeygUuku9EXPiqPB6geHmn3VTJjUaUzRs3+GE4kGSRYrAti+Wmy40ukMB
         82Mg==
X-Forwarded-Encrypted: i=1; AL+hErGkg4kmg2yPzwcBnog4PtZOl5NcNTbGD+VvQvp9S9mXEtfCK9Vw8kbKzYya9ZvmwDjbY96Z/BNAJyXPLaA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnAqCi+onAfruIkHjf1fgrqUxBggLBCwR2gYI37puu9eLwi9SS
	AxFb8kP3wJ1OAPR8xrxE4VRC6YhpaFhFLqVYnBOssMLQDaTbGGmCtvadxZAq6dAQkZYV6r+qqip
	kDb8Eq72cAZ+0p3jkPoNIEY09zm90RAHMBuRiHYEFgxypK6YeQLyoLZdwvn9x7bBh2A==
X-Gm-Gg: AZFdTZcCHVq7ioNOFkIoQmnntIBQpK1tQQsGCltUA5Juxb/WKpjjZMFyXBvy9s0j/1c
	OksCCn/ZKHyLUcgoFHyBNJRpu8h44nuIAai4KW8eueBj7Cwen2Zt24ypGDRdjS1aRkp3Ai8TjkB
	oIIIxbHNNxgMuwzDIEi947wnHvYLmwNjxdUZnFB1ZaCgBMdJAVTijVop1A9njJG6QnsOYMfRxDF
	rg5maQaJZpDtqpz4Zsj43rK8t1LRqk5GvVddDZNtlI1ZTieevHOBIxJ1frP1Lu+EDrX6H1zFkml
	SMK1mVSsrOVYD0FnfSyh5Lv2f56ssnBzDg/4x4w7tYhWAcc914fh4y1iG7YB5Z0xYbb+QdCokxd
	sUZKmZ8LPjMGF0WN4wkPR1KN7pAfgmPUwScbtQaXtEDmCPuMdDeoB5+/kHvn/uThxZPv2U5Rfhu
	a3+3HW5RrdQ90k+joqlvIaeHzZsVvAdsKYUM7g+4KPNyGVEqxQKQV5sB0zvCNCZRmOLLZU99TLP
	jeFMBbFRafTvTBewfVPLYz8u/Wgc81MGRZiu1g+jBw0annbrEV19i7e1FcQHDwJHjA=
X-Received: by 2002:a05:6000:2409:b0:4f1:5f15:6fe5 with SMTP id ffacd0b85a97d-4f15f157272mr15690635f8f.54.1798536515354;
        Tue, 29 Dec 2026 01:28:35 -0800 (PST)
X-Received: by 2002:a05:6000:2409:b0:4f1:5f15:6fe5 with SMTP id ffacd0b85a97d-4f15f157272mr15690606f8f.54.1798536514997;
        Tue, 29 Dec 2026 01:28:34 -0800 (PST)
Received: from [192.168.1.99] ([67.218.234.114])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm47907612f8f.48.2026.12.29.01.28.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 01:28:34 -0800 (PST)
Message-ID: <410ba1c1-221b-4cf7-a6bf-b4878dc6b05e@redhat.com>
Date: Tue, 29 Dec 2026 10:28:32 +0100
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
Subject: Re: [PATCH 0/3] Add polling temperature monitoring for SpacemiT K3
To: Jiayu Du <duge1256@gmail.com>, daniel.lezcano@kernel.org,
 rafael@kernel.org
Cc: rui.zhang@intel.com, lukasz.luba@arm.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, dlan@kernel.org,
 troy.mitchell@linux.spacemit.com, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, p.zabel@pengutronix.de, me@ziyao.cc,
 linux.amoon@gmail.com, shuwei.wu@mailbox.org, linux-pm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
 spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261228145434.47765-1-duge1256@gmail.com>
Content-Language: en-GB
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <20261228145434.47765-1-duge1256@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Jiayu,

On 28/12/26 15:54, Jiayu Du wrote:
> This series adds polling temperature monitoring for the SpacemiT K3 SoC.
> The thermal and hwmon interfaces report temperatures for the SoC, VPU,
> GPU and four CPU clusters.
> 
> The series depends on the K3 eFuse v4 series [1] for the primary and
> backup voltage reference calibration cells.
> 
> I tested this series on a K3 COM260 Kit with the SoC information
> patches applied. Both trim cells read as zero, so the driver used the
> default calibration. All seven channels reported temperatures through
> thermal and hwmon. Temperatures rose under CPU load and fell after
> the load stopped.


Re-ran the load test on the Pico-ITX with this version. All seven zones
work through thermal and hwmon, the first reads after boot are stable
(so 1 ms settle is enough), all zones climb steadily under 8-CPU stress
and decay afterwards, and no tsen interrupts appear in /proc/interrupts.
The unfused unit still falls back to the default calibration.

No new issues found. Feel free to add both tags to the whole series:

Reviewed-by: Iker Pedrosa <ipedrosa@redhat.com>
Tested-by: Iker Pedrosa <ipedrosa@redhat.com>

-- 
Best regards,
Iker Pedrosa
