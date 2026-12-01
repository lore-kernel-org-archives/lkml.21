Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796131896;
	b=xAHhV9atHqj0OqQkCeU73x4fW+x5puSHSlwrMGdRuWgHYgLx2aRgKa+2mbGT6a5c1Axa
	 0kbeRsAcfPoMDL77qOixAxTyw2MtvzgEE23oj5CBFGKOLubiu4cMPZW4MgtbVmputSPvB
	 vxXC2TOP+kSPFsm03mxZiqsIY1pzrSa4T/QvsY579KTEHci5cPxeaMzMmW6Y8ZPn0IzRm
	 yqCOACNWogxaKSrnfTFg5zz5ABVZKei+o/69IRK/UOlvPITJV2VpOKb25x+qz/h1Rnu1+
	 x75x7EUf7RZULhf5TIJladt5u8vryvlYqw9M9G89fGO+ETuZi54YC2e97esDnSC2/wA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131896;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NjXCcW7CBUkC+HXO6xK8U7kk/IeaWOB2o8aqHSxIgDI=;
	b=EOlvU9ZqaJFd4hPlYANzC1y7/tu2zJnGGXj0T6Lfxw6cluy4Jkov/r2S9gKj6uICQADF
	 t5qzJ9+t4aih/OL799RpbWtifATvxSRhLvjLS3Ix6tDKFcCquDVrbzma+/H3I3uwAMG0h
	 BhEnBTWWHdzjVXb/oLxEQ9TjDhgxW2NxImGNK2YWDvhaFaBftpOrcMjsSYwflFiwPQXJi
	 huCXreLK26KYXv17USI7mQhBc6XfycDzY1McJQhR9v1im/BAr4etLAWNXflOZF9dswNMj
	 c7nXfa0vzqqk05DAeunsP0lVDwTfAqIVoV3BF9/JicAPcIo+khlUoQPTk7gbnzDvJIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mZnsCzQC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i9Hp1lMq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4A9A606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4A9A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mZnsCzQC;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i9Hp1lMq
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1jNi1301735
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 13:31:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NjXCcW7CBUkC+HXO6xK8U7kk/IeaWOB2o8aqHSxIgDI=; b=mZnsCzQCd31C/088
	mzU2/tsI6Xx7YS2oXgM1JwKWkfgCFWvndvPzUgKayzVMLVSNKaVb16YcX0hG1Ipl
	mCbgcEekXrSyMbOeIwYX4GBVAaMUWYy/Kz5Arf7r92PCUQoQCXPEu36AzFN28/KU
	LJlWAmtM+VTlpAvPLVZv2hRAWX6gQlaV7EU7xARVdE+yCus59TXiIbAk52BEtcTd
	wHvZvNKc61ff4beTB6CBjSY7rgvkTIpqSOs7TOjJjNJg0DTEYMOhDjfN3YfuvazF
	aK9q7m46V9XrhQO8xGi1V0maM1bfV5JOsumyTnzuYUOS6D7HahFb2Cug7kDDyWLx
	/KeDIQ==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sa21msc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 13:31:34 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b0f1c06332so172037757b3.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 05:31:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796131894; cv=none;
        d=google.com; s=arc-20260327;
        b=JgniRqEkomBsTofq5s6hgepQvrjIK7GemE3cRLQ1o/3eoH/WR6X/dzRyBlw7HusRjL
         SxtmnSF06ZmBahR5fTO+qcDhFjx9OszAJSVr8wLj4T4gL9E8pP5Ol1l5iEVhRUthxBQq
         aCLuc67wITU33ZrTsH5kQu+UEYROO8k9jKyNVaW96c5XCZRvcVNuHRh2fOnh8KybckOA
         A2t8Fbdobgt5Flsp4DiY8pA30Wke6rcqdRhg3W41kuUkJIpWoFyGxcH/H4+2TL7QtDbc
         V3PcSamgPQRNzZPqWNz9CKjOvs5T7QGojSIbcZZVm2yoV4advtPN9YOjE1UEg73rjtJo
         Wreg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NjXCcW7CBUkC+HXO6xK8U7kk/IeaWOB2o8aqHSxIgDI=;
        fh=IzaTXqkssqpJQbXumKVOJlRRXnk7rMp582FoQ8D6PsA=;
        b=h3/weywmS44XFa6wEYd4B4jxz9oOeXvOMqcI4IBsUoURRdMVZJN50vysq5/n+SE9MU
         W7d6+Bb3HtuRrG7mraLB+SqeV4v7QySjuGTYR3jdNaue2cdmzteyIidOi2N1/jGFD5Ay
         n/fWDQmhbnY6rpfcvOI7GM2XeZImi9JmIIKdGshSKO2oYmCqT3I9m4rW2nqS/yxemVpD
         sV2BSncdp89vYe0iLHHwbQWy8EV3I8Nz7loEngZjqRGAzr1VyjPa2e96+Wmp8beldJMf
         SGR1Oh+VnfxxDTrq7ikvMC/8g5GR6G4hBVnySXKw/QiLlKH4C4RkljB3xOWMNRxGK9G8
         2Wwg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796131894; x=1796736694; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NjXCcW7CBUkC+HXO6xK8U7kk/IeaWOB2o8aqHSxIgDI=;
        b=i9Hp1lMqNjvsOcIV8a76pKs95dstexyO/kLNUFcNjJn6vOeqc7N1AKeKHIds2Itd7h
         erSO96bp96+a5zDgn0SLZFeY7I+xkTpJp0wonA3yvVW8jpyrHyTL61Ms3/JyLV8FY8qX
         izbA6v1rWlZw+UsD42B+DSqP7VqpBAVLnJxObuSJRD5DMqoUJBywyqwwETkFgqDL0Vlq
         SdDnfD9mR9i+tyrvVkhC4Fqeg0uJCKSyPgVXgfU92ZlcMiQv7t4V62+OR3TF9owLL+vk
         M3uMpuGuvjmyEov7cPEBcIu2B9WwA2fXz3li7cFn1rfy5zlhxYsSuRQxpVnqI9ieQNY4
         +Cqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131894; x=1796736694;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NjXCcW7CBUkC+HXO6xK8U7kk/IeaWOB2o8aqHSxIgDI=;
        b=tnxSOO91DRuF3zJBs3kK2kTYqsg6gY4JXmWpSdnNbz4OEEUe8Uoj25nlipQKlIirfJ
         SxFaFnZ+p6rBM/MoL5uNhoi3G4Et5gVtkVptf5eYKNoGt5m8ude0yR4qfcKER3Wj0D+n
         DHBaSwQ9lFjWmjzbx77etEnGM+9G3VLCYevujt6cvFR6bOmS0o8OpvIbOYAxKDArW/ie
         gUbWlFM8pf38PzCsM8df7qoiMAyUYpCc9raBds/WkPNIFEzm8LPkC2JZEjM1cqNsH75h
         /pfnbLrawFsmpRgy9ix0AV10U10hszG4mJ4k5m8KfBRTMSHbQZVvV6loNSC4fu2NoVlg
         F/Vg==
X-Forwarded-Encrypted: i=1; AL+hErFJY56vW4LINu1GA/1+DrcGI6lXuDNhQUWYkm9LvAQlL7iA62+UmqOcUvGuZVeKzGaA5XdIJnBR40s3x7c=@vger.kernel.org
X-Gm-Message-State: APuU4Z84772XvD+ak9Rc49og8xNMdMwjv+vhTjgEV2TnRQKT4nrVslGq
	Dj3XljHZUnK0wOjlgKHw2vLa4FcuCM8hl8h/OB7VaK1DrRh/2mWfalT6QthEPtVRfV/Lqc3TCIM
	Cn/pSidRna7aZA7CMTHP4jcm7Q+WWTNjtUohZ7sCiyMKahymQeZftHXRbn6RsPCOeAJyF8lZfQN
	e4j+Qe7DHrYSNP75CcDo7Q56z+HdfEy0XxhAB8c2M9+g==
X-Gm-Gg: AZFdTZd1ATYscbhZVXeuoqoG+xZOv6UOzpmx82Y2HVp5oXSiQfboTfG3ryQ+KdZXbZG
	W/GvlKEuxPT1eCh5ivdtaaISKmZj4pq/19SDcmsOWIXHwRN4GK3a2Nh/fWfUONJrIebW+xgiGnN
	ZMlFkULwUOvRsXHRW3jok+vsOzpMhND/VvtcrAD10ku+M0ujM2E41o5ydiXHGxZ7dN0fmYr33hY
	DHw0SUUq7DIi9I3r2YDycHQ3SET5eU7Ht3wjF0f
X-Received: by 2002:a05:690e:4009:b0:674:1248:2b87 with SMTP id 956f58d0204a3-67df43ce22bmr19163165d50.29.1796131893274;
        Tue, 01 Dec 2026 05:31:33 -0800 (PST)
X-Received: by 2002:a05:690e:4009:b0:674:1248:2b87 with SMTP id
 956f58d0204a3-67df43ce22bmr19163121d50.29.1796131892501; Tue, 01 Dec 2026
 05:31:32 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261113-tee-shm-dma-sync-v1-1-19d4efdfb4cd@oss.qualcomm.com>
 <CAGgiveWm-xH_SjA5QrBJx6NtQhWyQWMw2FvfSd9SfG-wghpwmw@mail.gmail.com> <awbTs4Ad041c1AjO@sumit-xelite>
In-Reply-To: <awbTs4Ad041c1AjO@sumit-xelite>
From: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 14:31:21 +0100
X-Gm-Features: Aa3M54o_UFGhCey4ll9i3ZUBk6js4PPEn_mfikgg-nFXtuI3jobvY4T3thHBcZ8
Message-ID: <CAGgiveU=WWx=1D5qu_1WAD+L3vCp5BGPO8ah1KRExj4pzzsgWA@mail.gmail.com>
Subject: Re: [PATCH] tee: shm: sync DMA memory for the device before it is lent
To: Sumit Garg <sumit.garg@kernel.org>
Cc: Tyler Baker <tyler.baker@oss.qualcomm.com>,
        Jens Wiklander <jenswi@kernel.org>, op-tee@lists.trustedfirmware.org,
        linux-kernel@vger.kernel.org,
        Vincent Donnefort <vdonnefort@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=A8/5rKWG c=1 sm=1 tr=0 ts=6b0ecc36 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=6jbKIeu7AAAA:8 a=VwQbUJbxAAAA:8 a=1XWaLZrsAAAA:8
 a=EUspDBNiAAAA:8 a=BmyAX1HEWeMLoxLZJOwA:9 a=QEXdDO2ut3YA:10
 a=kA6IBgd4cpdPkAWqgNAz:22 a=-0VUF4iAjVmhXKmeMUOz:22
X-Proofpoint-GUID: XaXIoXcnecZhXx33pqMYaztVYnGeDpzo
X-Proofpoint-ORIG-GUID: XaXIoXcnecZhXx33pqMYaztVYnGeDpzo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MyBTYWx0ZWRfX2lMqf2wQzocW
 ZG2hCfvEWArB70UHUNlm3+RAOYuib58GiEp1U80zqIHdpZDrh4BeN5LdA74h8k3vDp+4EueTJw9
 TaVeXvNKm3ryEj2bcutjpIPsOHX7Adk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MyBTYWx0ZWRfX5qCuACET6SZq
 hHfgy2udtQfpcO/9v7hcgAK09M9oaAOC870rGslYcLnuwErbvpCthJ/mxJdOCl4u/HWlUnUeHCm
 +21fJr6bp2aFB/1CeYhsYOiVIX7gWTZrD1uHEJwhZc0D91ZGFNECzg9DHcmE1X5KMWz4yfh03ip
 wZkr49EpBHCceksDxojaiz/CSW4Cgd7JHJhnbdIIS8yBBUXm92Juu0wCTgcmgW4/RI/qON6cWHb
 c2oMRnEKlJ2zPXb/sBf8wts8MhiXRXvzPyPxAsw7EuMXRZkp8ELy4W7iZYnImZRtQpfMLwYoXsK
 rDAhAUAWfINgNKQyMyN9PZji2zawgOHOIfpw4drufsOfVs6v50YSWEvJs7IECRI/drc7IjE/B8t
 9ysRzuCMRkETx7scLEaZ8h/567wWCzN1s1cKAui7yaNsfDVJMEjWLb2eh9U4ArLeuM+XHl4/lYS
 CbSo7BgnNKue0GgcM1g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 malwarescore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010053

On Wed, Nov 25, 2026 at 1:25=E2=80=AFPM Sumit Garg <sumit.garg@kernel.org> =
wrote:
>
> On Tue, 24 Nov 2026 at 09:52:00 +0100, Jens Wiklander wrote:
> >Hi,
> >
> >On Fri, Nov 13, 2026 at 2:22=E2=80=AFPM Tyler Baker
> ><tyler.baker@oss.qualcomm.com> wrote:
> >>
> >> tee_shm_alloc_dma_mem() returns dma_alloc_pages() memory without the
> >> dma_sync_single_for_device() that the DMA API requires before a device
> >> uses it. dma_alloc_pages() zeroes the pages through the cacheable
> >> linear map, so the zeroes can still be dirty in the cache when the
> >> optee protected memory pool lends the pages and a Secure Data Path TA
> >> writes them through its secure mapping. A later eviction of those
> >> lines overwrites the TA's data.
> >>
> >> On an Eliza EVK with OP-TEE as the FF-A SPMC, a TA decrypts into a
> >> protected buffer, a read of all RAM through /proc/kcore evicts the
> >> lines, and the TA's digest of the buffer no longer matches:
> >>
> >>   frame 0: 0e534d8c..., reference d98ddba1...
> >>
> >> Sync the allocation for the device before returning it.
> >>
> >> Fixes: ab09dd6d9201 ("tee: add tee_shm_alloc_dma_mem()")
> >> Cc: stable@vger.kernel.org
> >> Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
> >> ---
> >> Vincent's direct-map series [1] cleans the range in
> >> dma_zap_direct_map() before the lend, which also covers this when it
> >> can unmap. It returns -ENODEV without any cache maintenance when there
> >> is no lendable pool and the direct map cannot change (arm64 with
> >> rodata=3Dnoalias or rodata=3Doff), and it is not a stable candidate.
> >>
> >> On a dma-coherent TEE device the sync does nothing. teedev->dev is not
> >> configured from firmware, so it is not coherent today.
> >>
> >> Without the fix the TA's data is lost:
> >>   https://lava.infra.foundries.io/scheduler/job/554467#L2262
> >> With it, the data is intact after the scan and 50 lend rounds:
> >>   https://lava.infra.foundries.io/scheduler/job/563840#L1979
> >>   https://lava.infra.foundries.io/scheduler/job/563840#L2008
> >>
> >> [1] https://lore.kernel.org/all/20261111110738.872947-1-vdonnefort@goo=
gle.com/
> >> ---
> >>  drivers/tee/tee_shm.c | 3 +++
> >>  1 file changed, 3 insertions(+)
> >>
> >> diff --git a/drivers/tee/tee_shm.c b/drivers/tee/tee_shm.c
> >> index 5c47a36916c45..70a273a425f88 100644
> >> --- a/drivers/tee/tee_shm.c
> >> +++ b/drivers/tee/tee_shm.c
> >> @@ -297,6 +297,9 @@ struct tee_shm *tee_shm_alloc_dma_mem(struct tee_c=
ontext *ctx,
> >>         if (!page)
> >>                 goto err_put_teedev;
> >>
> >> +       dma_sync_single_for_device(&teedev->dev, dma_addr,
> >> +                                  page_count * PAGE_SIZE, DMA_BIDIREC=
TIONAL);
> >> +
> >>         dma_mem =3D kzalloc_obj(*dma_mem);
> >>         if (!dma_mem)
> >>                 goto err_free_pages;
> >>
> >> ---
> >
> >Looks good. Sumit, do you agree?
>
> Looks like a reasonable fix to me, feel free to add:
>
> Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

Thanks, I'm picking this up.

Cheers,
Jens
