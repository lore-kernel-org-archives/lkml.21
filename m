Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797101011;
	b=gcLr8957wJMEBbxhYrl8o1T8UWGzd3Acjy4WnPb4GX7nlEa9zgeaKTsF2fTc+Yp/eo8r
	 /YEv5XL/5wINnu2eAq/P8VXPG0ORTLjuJlmwvh1mof7a0ylK31rM0PVp2orhruiPD89jo
	 2SQuM4e1uN+hXT+Bmkb2N0t7UPJtaThxLilIgh0Gn8ythLqjP3H+o/WXixRaI49GEmQSg
	 VX8ObV5Q/aDzpjltoOTKHljY1Uk+mPR/mcY9e6HaFK7J8iluzBwGsCudZoQ9ZxMrQdvw7
	 VJo6eysNFP1Ka7gCaM4HQjP/v0NVVZgNWAa9skw8+8nX2/H3KkrvdzB35Ty7gMO5cTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797101011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UdS9n19CU149hfWxszk2MutO0R58jj9yzEk8+7pDgvM=;
	b=YVQIHw+XdC6/HJu9otMrpOfK3by6dO5Qnk2EhEQR63N2ssdIxsdI8rntN7asIrzi+7cu
	 VsUmJh2fJccqTg1dNr1/cqnYue14LpTbGD8l1TKbn4Q1QOZKlipEdvnmLLj85x5bwkf7Z
	 e9S341hrO3Odf13uGQzDSoJcspPJQbOIQOy4butRMx2nZdxfu5DagqVVIfaqC3JVZP4MF
	 qrwFVhMmmXRzu0+x5oR7pFn0OUmD0qdNF0odtSCktQWDJKsJfI4N0iVvkLvlWpBUa9NpP
	 TLHWHr0/HqWFQCbWkRUB32MPQ+ZgXyaX4bBaEzs2mvH2YqSHl8EJJQoLpuU4APPzUDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MnoPQUkk;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94E4A606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 18:43:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94E4A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MnoPQUkk
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-71bb0f27587so1362777eaf.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:43:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797101009; x=1797705809; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UdS9n19CU149hfWxszk2MutO0R58jj9yzEk8+7pDgvM=;
        b=MnoPQUkk3kzAgQTCbNeoOTn+KpTn8qtRYmyGUlIDWNeSSKrbyjGuZq/CQsm4dZslZA
         jOSFhv4Yxs8u4gzDKixH3hswaM+hsXl6MEtjLM4CT4paSsCSI69rZX4HigWO5+F426Pj
         GHmlSBujiIor51voGy+RF0JuDBqM2Ub/ZHaPhS5S1ADsajuT/SOikoTOl1wRsn6gyqNA
         cYLutfFo9JLsnh1QIt0C9je3gLg0PjCHPRP3AwE2qNH4b3hHQaqTZVEabKbCiTK1VBHC
         tur7qAWSF0nr3lHBdubjpFjyyqdIuKGVYO7NouDQzrghPYCBFV+Xq6WVVs5gVuLvOfHb
         V6ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797101009; x=1797705809;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UdS9n19CU149hfWxszk2MutO0R58jj9yzEk8+7pDgvM=;
        b=WBJLf5nlx09o6Z9pcRoMH+wM6X0u/J06HPURURYYnwDNO/gUJs/YavTeyHpGgQ6M3r
         ZD9ZBEK8BTCdRW3p/NK06KunFLYzXsWUb7OW3E3TY0+5Bm0l5/oCeys9s2jJSVkarp5I
         aYsDktXmp9XFRjR+Uf3/9IGBXkvUwEGCvBjLySDNUKCIMaFVKmy1/19OL3wg9AixAxGK
         i8fqS71aerkEJ2rwfXJzXxm3VOoKVYH9A3+yEBORmPYfnzQ5uhr9WEtdw3OREwJcnR0S
         7PGrpewQDrDulOePl21UL54d2tOTv/34DonvQsaMsyUIiI/0WGn162vyfifeu97RPrSS
         judg==
X-Forwarded-Encrypted: i=1; AL+hErEGpkDt61h43nybavCmf2hsTl10liT9ROAklJHc8z3WJHbHrDEYbUSftbSWqwi3mm1Jo2VbpfOnt5N5BTg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8qDsSFccxf2MeWh8wWA3GpdMCl+vXswKR5On7LRDg7NdosUHZ5
	cNGRMD09aJ3HIBths4hqLUrU8ZeIZe9WMrjnGTQplsfpUGIP6kiliT/7apMZfg==
X-Gm-Gg: AZFdTZc2CrlLXuZRvtwHTEg4XEyznsie/kGBsjt6HsIiRMupyDl8GUNF8cloeNftqx4
	dsO3PC0f0BVlQpbhRqmmUaqav4M+rMGA+DWb5Ml1rb9G7hWjsLZvma+f1bUJDgjHEAgZGxLpAL9
	2KYBIkOulX93EcDhkhJcN38rFrB42Z56X6MsK8zrXdxVZCY3I+aGmIgFOqNikMazeAsGrpQ+go+
	adHtScpjopnsoXQ/VRFm4Thgx84HzOxkN53QhPGtJ9gPTJMDSn1WQguYXE6htFEfvUF9u2C6JZH
	BYWcFA01II4ZZyg5PPl3VV4dOGxmC/W64XUTCYoojmysI/YaJ/Te2tf8BEMlV65CpzjsCsdhfyR
	Jmk2vHJizc9WWc78eSNxluBgQtM59AubQMQPBEVE1U0+1kE85+TrHt83fwnS4Xi/J5nRKYYaCoE
	VvUWv65tn6u1orIbTCb6/Zyc1IjSLHJHQxSrzyHV2Z4oxpaS1oKJMu04Dm/7EgtsA5aXOArGdMq
	4Xt2G/sFUu/MXmTSYtKAGBtD0F1hZ9JXTds0jIKGX1pUGv9fMkK4LWCtlibzzpezqWR/1vS5cFE
	SxwllYEHJkN816Oy+bpS1QC1FRgbQcMT0ifue6HP0wn7rOvkazLQmte6bjm1KMpl/zFxnWNBNbc
	A6RgS0FkAoGTUtaM+7AeKOjWBirecPN52emfLq5GJWCfmzLTmxVYm7oTl8ABlBYUBFWs=
X-Received: by 2002:a05:6820:f02e:b0:71b:7d6f:d41f with SMTP id 006d021491bc7-71c621cd7b8mr1759440eaf.3.1797101009460;
        Sat, 12 Dec 2026 10:43:29 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd3cc2dsm1792744a34.13.2026.12.12.10.43.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:43:28 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Eugen Hristev <ehristev@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hans Verkuil <hverkuil@kernel.org>,
	Jacopo Mondi <jacopo+renesas@jmondi.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] media: microchip-csi2dc: don't put the input endpoint twice
Date: Sat, 12 Dec 2026 18:43:10 +0000
Message-ID: <20261212184326.1160370-2-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

csi2dc_of_parse() passes input_fwnode as @prev to
fwnode_graph_get_next_endpoint(), which drops the reference on it, and
then puts input_fwnode again on every exit. On OF_DYNAMIC kernels each
probe leaves the input endpoint node one reference short, and once the
count reaches zero of_node_release() reports a bad of_node_put(). Take
an extra reference before looking up the output endpoint.

Fixes: 2de0b3c0f678 ("media: atmel: introduce microchip csi2dc driver")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
An LLM helped me write and run the reproduction test.

Tested on media.git fixes 870d766e7558 in an x86_64 KVM guest with
CONFIG_OF_OVERLAY. A test module applied a DT overlay with a csi2dc
node and probed the driver twice, once with a parallel output endpoint
and once with a CSI-2 one (the error exit). Without this patch (3/3
each), every probe dropped the input endpoint refcount by one (e.g.
6 -> 5 -> 4), and removing the overlay printed:

  OF: ERROR: memory leak before free overlay changeset,  /csi2dc@d0000000/ports/port@0/endpoint
  refcount_t: underflow; use-after-free.

With it (3/3 each), the refcount stayed at 6 and nothing was printed.

 drivers/media/platform/microchip/microchip-csi2dc.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/microchip/microchip-csi2dc.c b/drivers/media/platform/microchip/microchip-csi2dc.c
index 0368f3e80c0c..fe18180f6b0e 100644
--- a/drivers/media/platform/microchip/microchip-csi2dc.c
+++ b/drivers/media/platform/microchip/microchip-csi2dc.c
@@ -593,8 +593,10 @@ static int csi2dc_of_parse(struct csi2dc_device *csi2dc,
 			csi2dc->clk_gated ? "gated" : "free running");
 	}
 
+	/* fwnode_graph_get_next_endpoint() drops a reference on @prev */
 	output_fwnode = fwnode_graph_get_next_endpoint
-				(of_fwnode_handle(of_node), input_fwnode);
+				(of_fwnode_handle(of_node),
+				 fwnode_handle_get(input_fwnode));
 
 	if (output_fwnode)
 		ret = v4l2_fwnode_endpoint_parse(output_fwnode,

base-commit: 870d766e75582759e2cb3d214a4c39aad4b031ea
-- 
2.56.1

