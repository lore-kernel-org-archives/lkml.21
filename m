Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.65.244
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907466;
	b=XS8p3bZImSBbdSOdBmmc037bod0UDOOI+N0piFTLglp4FNFFgOZGoA/+kd4ADhM3tDm+
	 w1ovirwRsjO9S3ccqBAFBLtuSMC99h2BQiCvH5VfLjuV0LkENg+tpJvnwe39kjfeBWpfP
	 3SjRfNewjHYUgzpTyEwwnMTajs6cFO/4dkD657B6DS0tSA7aH5ubZbsUKOBAjSlFINB10
	 Q5N3zHZTnoX+5YRvLxY+hlE3WZGGe3XtLSZUSj8soLlkP7jsMOJeJYM4gUJoeq99wlwNh
	 axXgGTC7AD3KA+H3WNpLCDXGlKAE4QR0zO0fqC1Q06x+c7kk+OWMi8vSyJ6U846hLDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907466;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Info-Out:
	 X-Proofpoint-Spam-Details-Enc:X-JNJ;
	bh=x7m8yuxU8UihodyW5BxzdplGMZMLmSGVXNO4wOZjOD8=;
	b=rj1oIDCSmBi8CyHdNqYqHCbfrbYO2xFC4t6uQqS4Yyw4DnQOIe1s8aV2Z5mrlaPCEoF9
	 eKCsbs7CZqGgV6Ko08Ld7BhojrPX6GlbkTeJ9Z9ZBClgphzPhdr8Hv3DvLk7KdwmOLbmJ
	 IGwkLf2ENkVlO5eiF2sCIm1sWiyjgoEfnjDbXqYKG6h2mhgTX6jVIQB395Qm3DDZWgRvC
	 kM7ZBmx/5nOlvdqqeX1tv1PdX12FLX9ICm6ur0xL3z8mkSiV8QIFf392Ife9CoCUumJ3C
	 Zz3l42RxZOplbkBkWngDCSsa0k/GT8wqixK8q1UOwiSSvH8FUhxb2Y24QxM+HM4PJDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=verdict.gg;
	spf=pass smtp.mailfrom=verdict.gg;
	dkim=pass header.d=verdict.gg header.i=@verdict.gg header.a=rsa-sha256 header.s=sig1 header.b=zhsZ+PyR;
	arc=none smtp.remote-ip=57.103.65.244
Received: from outbound.pv.icloud.com (pv-2004f-snip4-3.eps.apple.com [57.103.65.244])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D35E606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:57:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D35E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=verdict.gg
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=verdict.gg
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=verdict.gg header.i=@verdict.gg header.a=rsa-sha256 header.s=sig1 header.b=zhsZ+PyR
Received: from outbound.pv.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-1a-100-percent-8 (Postfix) with ESMTPS id 751BC180C6D0;
	Thu, 10 Dec 2026 12:57:40 +0000 (UTC)
X-ICL-RepId: 01a26007-e992-7716-8a7e-d0c0ccbff991
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=verdict.gg; s=sig1; t=1796907464; x=1828443464; bh=x7m8yuxU8UihodyW5BxzdplGMZMLmSGVXNO4wOZjOD8=; h=Mime-Version:Content-Type:Date:Message-Id:Subject:From:To:x-icloud-hme; b=zhsZ+PyR0zFHM5z74qZitFkH9ZNAC2yp6ycO5WYFoTAexxuhHp9x1/eEWmcEjA6xxCFlkMQzKhjBMMHTZ9BwoQJvjiTP3Tn4M0ntezPrDDzzVThjGkedcEJYnak8jOt+bSGi5PL1DGKPaZ/nLOovUMz91BdN93z+hf8nqptVq9RUmSqFZkSsu/hyQNr555XD73FeOO0MTBQV5nAgBHB+AVrS+b1plCRU5sZw6y6MQ4kAwQHZfAXU5mvKEehcLhR7cdmmHafGpDw9y+u67wIEAvUuH/u8i0iyFLj+PNWyq2YLxWIrAEMev5np5vdRtqo5ugnDd/pWoGK362E7aGGWXQ==
mail-alias-created-date: 1621344842221
Received: from localhost (unknown [17.156.192.29])
	by p00-icloudmta-asmtp-us-west-1a-100-percent-8 (Postfix) with ESMTPSA id 883F11802719;
	Thu, 10 Dec 2026 12:57:38 +0000 (UTC)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 15:57:36 +0300
Message-Id: <DNH2J5HH2W1C.19FNPFNCNRBBJ@verdict.gg>
Cc: <akpm@linux-foundation.org>, <chengming.zhou@linux.dev>,
 <linux-kernel@vger.kernel.org>, <linux-mm@kvack.org>,
 <pedrodemargomes@gmail.com>, <xu.xin16@zte.com.cn>
Subject: Re: [RFC PATCH] mm/ksm: use checksum to speed up page comparison
From: "Vladimir Vdovin" <deliran@verdict.gg>
To: "David Hildenbrand (Arm)" <david@kernel.org>, "Vladimir Vdovin"
 <deliran@verdict.gg>
X-Mailer: aerc 0.22.0
References: <89e64c5d-f317-413e-9fa3-9b7e0a7f0f5f@kernel.org>
 <20261210101704.54507-1-deliran@verdict.gg>
 <7ea683d8-7286-4c68-9184-34cff78dc0ed@kernel.org>
In-Reply-To: <7ea683d8-7286-4c68-9184-34cff78dc0ed@kernel.org>
X-Proofpoint-GUID: FEoNBOnER4PFO9MX7If3qCtVKyanU04K
X-Proofpoint-ORIG-GUID: FEoNBOnER4PFO9MX7If3qCtVKyanU04K
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1MSBTYWx0ZWRfXyl+bGPaK7M3T
 ce5tdgZEP2V2KxZFWKwv7aTwGsnBnPpG1BCPRMKD5P7pET8igu+dD8JNT72SbfsVzab0IjDnLah
 IBJsZzSyv6ITu80zprBucFM/pUcZkg8=
X-Authority-Info-Out: v=2.4 cv=arwnmiZV c=1 sm=1 tr=0 ts=6b1aa1c6
 cx=c_apl:c_pps:t_out a=aW9mcIavGNWWFvFFKOxBSA==:117
 a=aW9mcIavGNWWFvFFKOxBSA==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=c8vfPlyRl1mTKFn8zNL0:22 a=eMOhbpYSLeWYnl47yvuz:22
 a=fMU0TdURfNw7YnvI-bAA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1MSBTYWx0ZWRfX1XVqNJ2exLIz
 svYsziwI/5J0eS+DMMklMUnvHkMiDFirN1YiQPzDJ/f+DpqEs/wQ97dR+skPXCtiygyzjbzZzVP
 R4LNGfcdYN0DrtD8gmI6x4H0/PhLK/ij1UnWDU7SjvjHOKwt5QOpywkf+f2ZCoueZ0RW2LoRNdW
 I235zpyFR7LbjZdY7WksCdrGXnhxUCSjmUkAb9Re1eN8cy8Nha18Wuw/lYXobqyRYnGmtw6UcMp
 SVCIFoJC/rPWIbxVD4XooIGdju3aym+ifgFlCJMwV6BPq7IEM9FkLaN+yxcBoSvrBThMFNARAnU
 hhgG+ddnDiegX7sv++X9murqxkTKIfMbBIdW1O5wjl/oWxaWV/0vtmTqIF+W/E=
X-JNJ: AAAAAAABHIH1P/xzGGn7o+EIuZYmwXJPbwTsT6mt5dELhDgrc7cKh8d+bDQkLeKZ40WMEu
 zQtsjSfQA25IHhMnvj0tjPaiO2ubK3sKF3w+Lr3Z1QuQnDj6f6z7OyRgOUy8mat53kbZWo
 ibKLixjyaZriGLxYbkSWZxdfokiSIsOem2P9ROPwSpiXSiDZDsRb575QBfhS57G9KkTX8q
 zDq6QlLBFdIl05CjxJzwfbITQ94/ToSswLDdab9iMYtFMyac0l3bFUuxFRB8XE0IOKYPEl
 asH7djqbKejrrLU1HAIAro1muCMvNaKkRqzXZJ0pcgdQL5WPj1LOT52bZO+1U1AUrHcIod
 Zne7GzjwcESECDPBAfWAMbl6iWzEsf8sBHTbF/FYuI5OtxsiVGmQSo/5x7Q+D+20spA2Jo
 yHJ3HpAHgFzfq3Tt6uHvBDDGmGSzfj/vF+FfdZEfQawyE6sQPAuNkEsf3x3Czx7tfBDPiK
 7THG3JcyMyEP98jQxEWDuwjJfh3g7zVyDVa4XheNx782J+NoQnBElPLqVR4ig0QYNK2j+o
 L/v81hOWLvHzSnARaBzSpeye8x6hwMuufIK2ReQzVLr/Xd4znZBEhxILsZ7Ssf8FBVxOx1
 Vi/ImLatpMWZfj3yxmRZglU88GgQflQ2ZfB4Ax/aQ8sASoWflVSATjpP9QLEeU2xi5f8YF
 Z0Ugc5MxW7AAHtL5T4Q5NoSpmkrkqqYnHO6PcLWi38Umg6fD76WHi5JqhvstpjGcOkWJ81
 r8gZbmLbMkecMjzh3cAFV5xS/BhObXYGohuHhi+HfAfufMTi7OeUhXEzbR326FSBDr2FDJ
 PdlvIWf2AFjrY8ciw+jtIa2JH69V0RBZmhe/jTJqDU29/YRHIp6qLotDQDsRtmMn85/j70
 Dh63mi7ByDBaWl1qm1FxDNqZbzCaX9rJKx2uaM5WflhvFo8vsCnMIVQQ3a3AyatayaTrtA
 ivkak1k0JsJC5JrDlVCy7BTlZ19LntvL/IR50Jpv1orevyOtw3OPqyvmNf2e2pAvnsYEjk
 PNYlAf88dbLUUq+lUAQoj2k3FVsIzCVtjRl478jkahNlw+RgGHRfyl64E4GqNITlPPOe1H
 5a7dL2XEX43EhJZ0K5jZ3TJSyPgiGneiR/Sfv2A4JLo9MFbR8HhkUdeF4JRAoj5QPXEAlV
 ER3vXTrGozMfjWi6BXP9TDoLdPC3FDH3103jb39Kvn82ubD0D2Z4IKzt7HnFVD49beifjG
 0bHPoHcUuV82jFy70KaPGwVEKOphFCZypxrWBFA8GVugBvbOo9uQRe+etSY=

On Thu, Dec 10, 2026 at 12:37:01PM +0100, David Hildenbrand (Arm) wrote:
>
> That's my fear: "ksmd CPU seconds per million pages"

On the hypervisor, pages_scanned increased by 53.4 million on the baseline =
and 56.0 million with the RFC over 15 minutes each. ksmd used 85 and 46 CPU=
 seconds, respectively. The RFC window covered ten full scans, so those cou=
nts include repeat visits to the same pages. In the small QEMU test, each t=
imed run covered 65,536 page visits. I scaled that result to a million for =
comparison.
