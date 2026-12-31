Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798708923;
	b=2Q5MbwJnM9+H4XUHTU9vFowF/nND/73LE1eKbFBIFaUBaMlNXO411JUdYD1EO7eaHkUW
	 1SDUYfLRgLS5/R3eNzM4esFVbOLB1jlC/ufYGYdTL6YHGRM7YfLdSIcWRa2jWsiUW6esh
	 IDBttNpiofZ2GkDEnv+pvd7AJ9Jkr4nnC02pD+p5J7poISWm6THEWS7QTkR7pTbbXuvX4
	 pZBCCtsrf9Dxsa8Mq4L958UrlFR+1qUyyi96HW2qAAjtYMRGBmXdItVFoeWIAgBMNA9x9
	 1zA/meTPik+wqg2ZSx+skvsFG23uej+27RGnvfB/ezNr/zJUrVTBjkN4/UBSXTyDfvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798708923;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WKc3t9WoJ9uCmHB93j+SdNmoizats8djW7bp80MkCik=;
	b=JTLjwZtRyiPA/A4dNbGH9zv1e6oP6zWb9KxOJm4ttMy5snzRAxc9v8in+CJtVF8WpR+e
	 bKFKMr0FFNGSKrLoLHhWO6wV5Y/zeFAy/S/v0MogZtwVZZXdbmKrvA8RSy8bUiZN2ss4A
	 6peLO6GpNZ6CxMmLmcirhW4VBMOhIHWG3JouXqMGBSdGpcHGbKVHD46kCt8MHPJM9afwk
	 n8Ga8DxLQw8TcDHPJB8SrkdLxaJaQgA1iWCPldh0AEOAOrBRuIcCcr8pYAi+ZIGxLSRIs
	 3i4SPu3jCv/sWATsdvNvgPNKuD/oOVuXpmxLQeFJjl8Mee5z3WHOzMfAcXiA2yFXNSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qr6WqWl+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=acnUOLUB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56239606A68C
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:22:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56239606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qr6WqWl+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=acnUOLUB
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV5toKe3361354
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:22:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=WKc3t9WoJ9uCmHB93j+SdNmo
	izats8djW7bp80MkCik=; b=Qr6WqWl+b7gGjQcBEcdb8dRcRETclaTYdIpFfrA8
	YMe6YqdKeRuAyzrODuCd9fMuiw98IENezFbEfzKt75o6wVv4GVcR+cealQd0cunV
	AjTkO6DCDdF8w/DDAefF2A6DEYI/1gf1cGkaNb0sktAWcgVCFOqg1/huHLvSydCc
	qIbtIPGMCKhUstqwoOgtoWLWs0jRAazuQi7rFHbaZr8X7mU38kjJtpXpvKoCnwnT
	T+IsmQrX69BiudUJMLGYLOf8FokUPq3kKylG3DjaKb6Rkeot+9b/5V1XxFeYp4gV
	SLJRt2btVORtF7U1r/VuIr/nvlHmAB/zfBevJVuDU1EpQA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwdu40vrx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:22:02 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f69fa74768so77229605ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 01:22:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798708922; x=1799313722; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WKc3t9WoJ9uCmHB93j+SdNmoizats8djW7bp80MkCik=;
        b=acnUOLUB5PX3TiOB88cuA9ldMvqmEi9KCItKcAoN/omylok1MA06OBVZy/MZF/3pbV
         o/WoMt2SdXNakz1+VMbXA0C/UtmLirESfevRLVS0olwRuNjTTkFF/6dxtLhkE+sUo2mg
         3GOT/FoDWNeCD6mj/xZMS9K/HFIa6vzL1E/lqMG4LulRyNwAG6AlCwiIkj7dO9SQmCI6
         Hgd5uHRXH38N9XJcmEUcyO6ujDcLZ4tYaF9p2cFDvi2meAmMxl2omUYOwjP0DU+5QnaW
         LR5h7rY2n+lt3ueGnbgM9GyRALvbI8Ey3kPYeFgDGCvX+jfZy2Cs6kNJZz4oOkeFp7fS
         3hQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798708922; x=1799313722;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WKc3t9WoJ9uCmHB93j+SdNmoizats8djW7bp80MkCik=;
        b=XcIOQhKNggOjZBeQe+8iPJlxqYFKJvLjAwg7CWw0UWoQCVH3gKE23k3rRmKolw5QKU
         sJr8/vSSdaAYM2HewKRLgF1HVp23DulKq9QlXr5QaK01qlcMaptbqVZsuiBSrq8ILSQR
         JSvXHrsgZ5vVceb9ZChnilwdqd5CeJ+MBAM6TNI1FdB/2sRZ4oXyQsvXMQ9N01JlWgJt
         KFMl9CLr6kmzI/Dsbq99fQnsAeLRizLa5y9shF86dFtxhmUAWXBXSwxMmt0/wUJ/nsVJ
         g7JnK1zfw2cH/jJOmpgVyv9cpm0XzOrAmBZgfBGHqjUlfypjpjAnTcRfnP0ch5pKnEMw
         G3TQ==
X-Forwarded-Encrypted: i=1; AL+hErFiYW8ynmzIJEF9U0bBN/UmzXbwdGDT5+EOpfQWj29QS8wv1fhXVj/lLi063KnSxlEf4IiMO2+NbgZFsR0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOzb77q9BapzngGyRjY9E96HId/Nqll3toWqW6Hv3IN0+nrrp3
	LRbdq/17pB3rWh8EGD+/Btju4/oXKdmIKzPzNk7JcEJonVK6wewOLo9lwdz1Olv8S83/2Mt3+ES
	WAaM4o0+zFoIiQGylvJ3/TwH1GUfK6BcEGvmFWrIBUfdgE9xBe1U+nF5A21yevYwsRIA=
X-Gm-Gg: AZFdTZd/u1MAA6s4Z/o06epuSTXx9vHuqyyVHmX6Bi4fO+agFbeBZ3mFr0So9oRcJWS
	nQNUT3f3Y0OZtlCCNYxXWHwk6+NoykrWRz9h36Mpmbbvrow4ozckaWw5ZAN12JmLSRMeVw9HfcX
	oONRTtyw6qS7w4+CFuSI5AO3YWhtusm+eqkmZ6JjxAo+9IkOIYJBULwYyKIM823DCOaQ6e+f8Os
	JTrOaSRQRLhR099CIFexO4NkN+j4Y7g3Qry3gV15F7+MFPOitpjwCH0C4ERB2e/w3xiaQgp95ix
	AdwMY1ffd/Us2Sc0a951iQDi1/2NJQEGI0RtAVA1wlSqCzigB5BSHlXbfCTMJ0XrmJa+y5anwJ1
	5Dhi71zfOUWyP5wyfVZYiM6us04ASyNl+lZOmmUkQtKCHZ9fRQ5GZvLDIyMm3dP46IO8UZ9bDjB
	957zVeTsyOdsqt3gffR/wc+pg=
X-Received: by 2002:a17:903:46c8:b0:2f7:61a8:24ef with SMTP id d9443c01a7336-2f7722fc8b7mr249429545ad.15.1798708921564;
        Thu, 31 Dec 2026 01:22:01 -0800 (PST)
X-Received: by 2002:a17:903:46c8:b0:2f7:61a8:24ef with SMTP id d9443c01a7336-2f7722fc8b7mr249429235ad.15.1798708920925;
        Thu, 31 Dec 2026 01:22:00 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.na.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7165f8cd7sm233218595ad.53.2026.12.31.01.21.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:22:00 -0800 (PST)
Date: Thu, 31 Dec 2026 17:21:55 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: Vinod Koul <vkoul@kernel.org>, Srinivas Kandagatla <srini@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] soundwire: qcom: Stop accessing the controller while the
 audio DSP is down
Message-ID: <azYes4WzOgpAWiQq@QCOM-aGQu4IUr3Y.na.qualcomm.com>
References: <20261216135802.243329-1-shengchao.guo@oss.qualcomm.com>
 <8202d8fd-763a-491d-9f95-a2d19d544440@linux.dev>
 <ayOHvwHYorjE2Ykm@QCOM-aGQu4IUr3Y>
 <9e2ac5ef-0453-43dd-8f66-26f49e539181@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <9e2ac5ef-0453-43dd-8f66-26f49e539181@linux.dev>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzNyBTYWx0ZWRfX9yh2tEFVfTTy
 v0nlSF+ANeWWrfztMxvxulMph53BFVz/shmBURiao3hFyck8wqbctPoJvnyaDWNk7ifSQe+ZOTa
 g5EYzQ7dya+edpkwzf4KvkLf5++gZTQ=
X-Proofpoint-GUID: AKR0gIJJkIksZrSAXuwDxqq5pTU8R5J9
X-Authority-Analysis: v=2.4 cv=dPYzC+Zb c=1 sm=1 tr=0 ts=6b361eba cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=aNesyfuzsFiVYmhfdvYA:9 a=CjuIK1q_8ugA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzNyBTYWx0ZWRfX1SWaDNu1k+tP
 /XsGTH79T48KzYW4bLJockfOqqk55dtjAfp1Pe3N7G8Zuhk3NPXaJ5DjMVO/N+8gSW4j0mf/sS9
 3tW3EZbCa+SstjEWERCGUaS2Ew44YlGqGphZej3Kky9dekXn6DcXdk8pKqhT8jimeYSKX3+Gv2k
 wR+ZvZGFybkQ1tFvbQBxPlD/i5Yhew3fSv6uwnxD8a0M4a87Wx09sF985n0hKDe+w2KvyhWJFQW
 z9bu+S5AqB/jQZEvpcQgNWRgy3DDVC4feyxkqweHk6A7ELRHbi1wvCEREx0R4b6uD9HVF+HXBZ0
 2yS1GCVXEX5iF/UCQI9hbo40HQ/Kb27YngzVVzrHD6OUNRuRC1ntwPLMdcMMbW3WnP+QTJ6NDiC
 WPQB55i1U13bSBvV7K1Fj2xT60Ff4rUUJRh6UHDY8YnxOE4dH0sEMiEIMwk6RPTBFOKxF7AIvSp
 jS81hHMSuGiS/e7DZ0Q==
X-Proofpoint-ORIG-GUID: AKR0gIJJkIksZrSAXuwDxqq5pTU8R5J9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_02,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310037

On Thu, Dec 17, 2026 at 11:20:00AM +0100, Pierre-Louis Bossart wrote:

[...]

> > Preventing it is the point, and the runtime PM reference does that for
> > the access that resets the machine today, the one in runtime suspend.
> > The check on register access is for the crash case: there, the DSP is
> > already gone at QCOM_SSR_BEFORE_SHUTDOWN, and the stream teardown that
> > follows when the sound card goes away still disables and deprepares the
> > stream, which transfers on the bus. Failing those transfers is the only
> > safe option, and the teardown carries on regardless, as the card is
> > being removed. I'll document it as that in v2.
> 
> Yeah but the entire stream state machine assumes the hardware is
> functional. It doesn't make sense to disable/deprepare a stream if the
> hardware is gone already. Somehow you need a kill switch for the whole
> SoundWire bus/streams, where you only deal with clock/power usage. On
> restart you assume that it's a hardware/bus reset and work from there.

Agreed, that's a better structure than threading the restart through
runtime PM. Let me give the hardware background first, as it's what
made v1 look the way it does.

The SoundWire controllers on these SoCs sit in the LPASS, and their
clock comes from the WSA macro, which gets its own clock from the audio
DSP: the DSP turns the LPASS clocks on and off on request of the
kernel, through the q6prm service. When the DSP stops or crashes, those
requests are dropped, and once it is running again, q6prm makes them
again when its service comes back, a little over 100 ms after remoteproc
reports the DSP up in my traces. Until then the controller has no
clock, and any access to its registers hard resets the SoC, without a
kernel message. I hit that both while the DSP was down and in the
window after it was back.

So the two notifications remoteproc gives are both at the wrong time
for a restart: QCOM_SSR_BEFORE_SHUTDOWN comes before the DSP stops, but
after it is already gone on a crash, and QCOM_SSR_AFTER_POWERUP comes
too early to touch the hardware. v1 worked around the latter by
restarting the bus on the next runtime resume, whose clock enable only
succeeds once the clocks are back. That is where the state variables
and the suspend come from, and I agree it's fragile: it doesn't recover
a bus that stays active across a restart either.

For v2, I'd do what you suggest:

 - On power-down, a kill switch: from then on nothing on the bus is
   accessed, the streams are torn down without bus transactions, the
   peripherals are marked unattached, and the controller only drops its
   interrupt and clock.

 - On power-up, a complete bus restart, as after a hardware reset:
   initialize the controller and let the peripherals attach and be
   enumerated again. To do that at the right time, I'd add a
   notification from q6prm for when the LPASS clocks are available
   again, rather than using QCOM_SSR_AFTER_POWERUP.

For the kill switch, I don't think the SoundWire core can currently
take a bus down without bus transactions, as the stream state machine
assumes working hardware, as you say. Would you prefer that in the
core, e.g. a way for a manager to mark its bus dead so that stream
operations complete without touching it, and to start it again from
reset, or kept in the qcom driver?

> > This is the sequence the qcom driver already uses: the controller
> > enumerates in hardware, and the driver passes the result to the core
> > with sdw_handle_slave_status(), in probe, in the interrupt handler, and
> > in runtime resume for buses without clock stop. The patch reuses it for
> > a bus that was reset. A core helper for re-enumerating after a manager
> > reset would be cleaner, and I'm happy to look at one, but it would also
> > change the existing callers.
> Humm, not sure what enumeration means for a controller. The enumeration
> sequence is defined in the SoundWire spec only for peripherals.

Sorry, that was sloppy wording. I meant the peripherals: the controller
has a hardware enumerator that reads the device IDs of the attaching
peripherals and assigns their device numbers, and the driver then
passes the result to the core with sdw_handle_slave_status().

Shawn
