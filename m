Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.85.231
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645857;
	b=QueXr6ME9D6pg7TDdS/Q+E+CvXQXe7UrdXtVlYl++jkrW5hfgIQ34YFLDYRCYVPyyEFQ
	 h23z+4vhQ6lTxGC+GYPA8gkYWCr4M3QP68Y/X7fFs9yywq/Wq2LhAaEyB/yamzEB0pHCe
	 SSpG2nO4UJC+MsujO1LzRmXJQoo28deEcQGzEEfUizTwaTHwcDY26dXQVVmntNQvdo7yP
	 kwvlCa16glmD/WBF3XF0MF+TJSj+mztgHcEEM3SPoDs5XnQdKfod633TXlC3r1f1U+mwR
	 2+7GCtphRi5tC7YZyUBEnX7nVKHKR4hlcOXJBpCXbnggukiHMJzP0ShX24bV9KTTtQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645857;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 Message-ID:X-Authority-Info-Out:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-JNJ;
	bh=eyYO948VwpEgBv7C+AKmf/U+pQ/YIAaA/CTeR4+weV4=;
	b=x+lfCnFbScjECxHIdiY+yLoiNVH4Q8MTIxTHXWTOW0EUJyF+nPGuKXICwY7qWljAWEc4
	 3vSJ+IzuAzLrYRjNRzEj5Ytcz6LM7SfbqDBgvOSubBGe7yZ8s2yl1mJ+gAEsRJMu05wcK
	 UHmAq6p4VYmXXLh58boO6zI94FKZYZ1w8byaX3GHGX8K3icpnBAGv23qA+5pN9F/GNXCx
	 ewy53wVURK33fMZ09dQ7eUP5EQhSTD5YKC3vHv/srNPQPHKjbl09I/coV03u01asBbxhh
	 5UHZO+L8x1YhQyTDbHeKpbzDS9zBK+3hJfx3/vgfWeOvKeStENv5FJXpesT7mRiF0zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ciderboi.xyz;
	spf=pass smtp.mailfrom=ciderboi.xyz;
	dkim=pass header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b="UABSuB/h";
	arc=none smtp.remote-ip=57.103.85.231
Received: from outbound.qs.icloud.com (qs-2006j-snip4-11.eps.apple.com [57.103.85.231])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28A37606A685
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 15:50:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28A37606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=UABSuB/h
Received: from outbound.qs.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-2d-100-percent-5 (Postfix) with ESMTPS id 420CD3000180;
	Wed, 30 Dec 2026 15:50:55 +0000 (UTC)
X-ICL-RepId: 01a2c7a5-b3cd-7dfc-a219-d2045c1f039d
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ciderboi.xyz; s=sig1; t=1798645856; x=1830181856; bh=eyYO948VwpEgBv7C+AKmf/U+pQ/YIAaA/CTeR4+weV4=; h=From:To:Subject:Content-Type:MIME-Version:Message-ID:x-icloud-hme; b=UABSuB/hhvRvqRKCFChp03zAdAlsEICcMHoVV/CekC/5+AzufqeEkVHqJThk1B4ppFUqc3ZAU2lJIEWfcw5SAW8Vc0GgDzMMN+bvOHyUaB1CMP+8mMvjpJjexQq2v04dMc8OQ6ZT5d49qyqcV2AvmzT2Vi1ceYWa2CYZQPez81FUHf5ZDgCeZZVHp0ba1PDPtmz8AYFTQZQuM358iu8jwtuc05N0E7F57T4HEPrzTZLcxzd0N/bQA5BLfV4qIwe6CG2Vo1kpz9tG/rQlNtbiwCgQhTuuuarhnl3Tjk2jFtBAGRVJb+zQzbp/vgpJmoEK+zODBIT/z+ibs9n8Qcvk7g==
mail-alias-created-date: 1729973774170
Received: from [192.168.29.197] (unknown [17.57.155.37])
	by p00-icloudmta-asmtp-us-east-2d-100-percent-5 (Postfix) with ESMTPSA id 4062230000A2;
	Wed, 30 Dec 2026 15:50:52 +0000 (UTC)
From: Nitya Naman <me@ciderboi.xyz>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] HID: i2c-hid: add ELAN2514 quirk and salvage
 misaligned input reports
In-Reply-To: <20261230154726.15998-1-me@ciderboi.xyz>
References: <20261228113017.14200-1-me@ciderboi.xyz>
 <20261230154726.15998-1-me@ciderboi.xyz>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <4jttk0rxgn-1@st43p00im-qukt15041102.me.com>
X-Authority-Info-Out: v=2.4 cv=RPMmjIi+ c=1 sm=1 tr=0 ts=6b35285f
 cx=c_apl:c_pps:t_out a=bsP7O+dXZ5uKcj+dsLqiMw==:117
 a=bsP7O+dXZ5uKcj+dsLqiMw==:17 a=HpEJnUlJZJkA:10 a=DBwwDor5xuMA:10
 a=IkcTkHD0fZMA:10 a=MKtGQD3n3ToA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=FseGFa0Ubrda8wqeEFuV:22 a=XGALQVQ-rAbCEoqNnscQ:22
 a=AHMXkUKxSUGHqkMT7cIA:9 a=QEXdDO2ut3YA:10 a=QYH75iMubAgA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2MSBTYWx0ZWRfX/EPC/guwu0dk
 IPuIIUXHInZ5u/Z6B+cHQ/QgYs6eIOo+t4J67QR9vGhuZlT0J7Meh8sNyw17Sd/Sg8aHFsZkALl
 1jc0usxhjozZtazP/INcYvdorZ01fOg=
X-Proofpoint-ORIG-GUID: 81qNpYfK1bQobziCxvSANvekcMOZTS3N
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2MSBTYWx0ZWRfX2jOBVMxMPpoI
 je002epUbbUPA6H7d5tUn5Au3nZe0i9CEDX53wrVWcA/UzfN4ZBsXwC2Mt+ukH7i42WgE5w9h17
 3c4qckEkR28NvktTp7jlDZkhc8o2WhjeGBHFI/YfSaVU1SEuznsWrWLp+ws7W7LdslchuJtw0lX
 bfL35a9brJcZn1pXPn7O/AW3FPFOkD2advqf85ZYN9pQMesgoyuDASWfLtT3HLia8j6gY3FRbOO
 00SIsAB43mi17E/QJem8ENjxW5Lu8F/8NK8KaAM/MJUQ4oJsBVHFLCbdbWvxelShk+s7hsH+DbC
 JYRnYKl0V0ZKbClhFyJ+jlecBRsMFi90ij+yepq9DWxVKqG+N332sFirG+bC8k=
X-Proofpoint-GUID: 81qNpYfK1bQobziCxvSANvekcMOZTS3N
X-JNJ: AAAAAAABqlFrJIv36z8GYSTcQbKCUwA8/qFpcpAMOUFH8tDZW6PrCvXu4PHuRLP8v/jniO
 Nw4DKBi15VjmbIoaxWt9pnfKSCWOSoIXzbAkQ+10WH7iUhhrorILpUBB7Kg14ACWKjRE25
 /EesDNOVz4i4jbefCpoyysnMpVjtbXPnMO8dPAqQpNrvkLuueRj3hrWJY7FA6ODvCu9v+O
 Jqp6p7GeN6Mi/5ldikRdmCPikzT3khRrbwapQt+cmPbk2Im83U/5e3GXiN1q1G6L/u+flO
 O6EKaquAW5TLvwZem10WjRlbTFXZr2lknXnn12kSJyS3Plq4DsRfjouZpf1I7GFx6GlvYG
 UgKc+icgazBBtGZ70egKnF3rIVy4vYNeRoTVYG9JYiVcFms33pdUXe+DrTYHBPXgWHkmg8
 WaEARgJJHUEBUDyTDXgtmLmL2NOjr5iwiUSvT3CutWrS0RKnqFVrZxTEbkYrX2Z8HLZqhz
 xzAj7Qk0bpi6wVd41EbLWO3Y5YSBIN/Z5Hrf+h/+UuR79vy2xQgXgnlxZqggnojVsWfmz6
 sHU34/kD/O2kkjODNNoX2eWezGpX0kWSDZ2bPrlaoxMD3j5PmpAU/KJtKc5UdxF28YFepi
 0lSxtPr8CY54vRM+/skCNG4L7r86VgUZaxIyZK5Q8LEjjmfCQv6IgPfZzRYNzrxMSJHSu4
 qVzScxUjmxLAeyG99d2l3dv2UqKF0lmu6skJ3l5kjHkr5R/cc+XVmEvIAu/cMu2+hmXs7q
 hZFiCvLIJsf4mZbIxYxCTqFF1PAfb7VgGLk1iU3z9o8wPh1+XYS5AZJcWiXA7GNPr8hLAY
 NPpndXM32SHL+GO1laHR2EUPVai5Wazg3tXci8MYbufpYrltKVMpTIlhP6P64woeEFyU9H
 r5S9PM9jcifo93vLntQ1BRWNcF3OxC709J7XgIMj/QjwfGpaApgTMcRAigmVr2d1V+U+B6
 2wpnKz4uRzmCY9PdAAC3J0MPxU4QIFnM2jitpwYdBgW+kFlOB+bZnM8f0DJkSnDZAovcte
 V9k/Fn3QoenldfSJV/WvoPsWtLTeKl1ZF0asYtWsco+TOaAqoEeRez2WQgtAhbOFVNcGZf
 Kl0CDRMshki/nXSVmcuhYp2QwBJKCXz+wgMoZQ7cg3HGBQ6r87rp5vqoV4uPvfp+0dX4uD
 ExRtL5Hciwz0OhORxwjGQArjrO2lYs4Q==

Please drop this patch (and v1); I withdraw it.

The shifted 0xff reports come from the broken PTPL._ON interrupt routing
already fixed by commit ebe5e01019951 ("HID: i2c-hid-acpi: restore
touchscreen IRQ routing on HP OmniBook Flip laptops"). The salvage quirk
is unnecessary. Sorry for the noise.
