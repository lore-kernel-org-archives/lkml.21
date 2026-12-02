Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224554;
	b=4u+/kifNWKUlLNkQOh+qgh4ySPv5PVyfgHVifJYSZEulbcONV1x4QO/4Ic9Zu1cdGpKy
	 /NWEbd1glC0dV8vXtWiBkzfdCKHYlcAPWUQXr/NiclLAqq1KryChVJaP+NXzxue65PxKX
	 JPvtmz8KMyV4JTXGZZ49mi8i+Xzh7Nyfvgfya16jUmor8fA9GqIYo4GtERCGmIOVdrF4J
	 8XZpzSgSNR4WeBs1edKl2FYSdUBjFhevvwLlAKftCNu0MkF7fp4Se1qPzJPOMov6gI35t
	 ij7teTpMZEQTwU9Lu7nDu0T5Hvn0NWnZOK9Y/tPjzPAoF496Ixld/P2kKov14xfp+og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224554;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:
	 In-Reply-To:References:Subject:Message-ID:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:X-FB-Internal:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version;
	bh=J9TvKlw6Rik3CrJcMoh0+5OiTVXofrxUzgZGby6F+MY=;
	b=Lh/36NeJjJOhHyO9G5tuR3rBpPwT5Yn5JDF5+OzY3zKXe3EkNdINijvQ0PKPyxCD50rz
	 TAEwEGsivKx5XEXMzLEmYndjnlFWkmU3FzeVJdFo2+kB/mjUcUv/YEFBw6XVcC9wgQjS+
	 dc2ngD1CEymz5D8hfe5n1CRE9IyNLMBQ4TRf+FIy+8WpWoQG5bjgpdzuxBoYyIHiVYCLG
	 GaDKv/rJDIqyZSBNP3shdNh/BL3lAAYN/dXT5ArAzdGFOqL6L4TJXjrFfpnCCSC7njE52
	 OXAJb/O+RNPUnLG6R42Lbvq/5X0lUIlI6RmA1tyf8n0f/ide8YfO4aYn3n/SGeZbgkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=meta.com;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E724606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 15:15:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E724606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Received: from pps.filterd (m0109333.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2ERNEa2517283
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 07:15:53 -0800
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4ja1vkypc6-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 07:15:53 -0800 (PST)
Received: from twshared91143.16.frc2.facebook.com (2620:10d:c0a8:fe::f072) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.56; Wed, 2 Dec 2026 15:15:51 +0000
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id D134D2FE84E76;
	Wed,  2 Dec 2026 07:15:34 -0800 (PST)
From: Keith Busch <kbusch@kernel.org>
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>,
        Lin Tzu Yang <rongh7426@gmail.com>
CC: Hannes Reinecke <hare@suse.de>, <linux-nvme@lists.infradead.org>,
        <linux-kernel@vger.kernel.org>
In-Reply-To: <20261130114711.842577-1-rongh7426@gmail.com>
References: <20261130114711.842577-1-rongh7426@gmail.com>
Subject: Re: [PATCH] nvmet: fix one-byte overflow in configfs string show
 callbacks
Message-ID: <179622453485.3405999.3121237981841960242.b4-ty@kernel.org>
Date: Wed, 2 Dec 2026 07:15:34 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-FB-Internal: Safe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MCBTYWx0ZWRfXwpfZUCrIDd+G
 0C3xTBOfbqbrchJv1TJ7fpT7yXUk8nXgWVz7M9sY6bHEX0FhQe98bcLzvYEv1ijxXFVbdVZU/Ky
 gFBPboEBxi9jbge5PdNTovKaTLzqeuY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MCBTYWx0ZWRfXzNd0IMO0wCTD
 Kb43F4xc2ndWdLhpU0ToBp8sN94HLEveygMA+M1h4HCWjX05jb9LQWwA7E2IY7jeUfMQ2l7iDGL
 PWI4yk7Gh/sP10ZzM9M52QBZRCaJu52mQIa5rgMaEo1BEvCSAen48+9Sz1WeDJOHuTpSjrGlo3+
 BZ2OMONPxSTix2KE7nfaOokBLOJFpOu065rhJ5qJBCWUthn4JBM6HZTjToc5aAq9gI++hWaTcPN
 YfD0n6/jv54vqUWi5+OTj01oqkBHLjSV5XGl9HTmZqX6DgDEjcsMYyYXvYvOX38BQ4ip3WpFOj6
 RdhuNLwugJs+SQOEh32ksR95C0+PWNht1PEOkMl7Aqn7qFqt2TFZ3gltyWy133Dm9lKPz2e2jc6
 gGX6VsyRouqpnOruL6sqr1twCoxGYY5s3bJOcahptIJiCzdYBp91JmrmVqa6v5NAeKwnEh/XWVy
 ISKlf/AFN0Cgel/NoNg==
X-Proofpoint-GUID: 7IJbtGgl52toI_UAQk_Y-gJXPLr3K5d0
X-Authority-Analysis: v=2.4 cv=N8O8hG9B c=1 sm=1 tr=0 ts=6b103629 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=tpM8CJlwf7uhpglF1g9U:22
 a=VwQbUJbxAAAA:8 a=0JgGtiaBdHo5TD4GksoA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: 7IJbtGgl52toI_UAQk_Y-gJXPLr3K5d0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01

On Mon, 30 Nov 2026 19:47:11 +0800, Lin Tzu Yang wrote:
> The show callbacks for the namespace attribute device_path and the
> host attributes dhchap_key and dhchap_ctrl_key print the stored string
> with sprintf(page, "%s\n", ...). configfs accepts up to 4095 bytes in a
> store, and the store side keeps them all, so with a 4095-byte value the
> show writes the string, the newline and the terminating NUL, one byte
> past the PAGE_SIZE buffer.
> 
> [...]

Thanks, applied to nvme-7.4.

[1/1] nvmet: fix one-byte overflow in configfs string show callbacks
      commit: da4d3b7a809a62d230d05aea80272f7682e890e2
--
Keith Busch <kbusch@kernel.org>

