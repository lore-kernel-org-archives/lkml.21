Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798046632;
	b=cOWhM9/PfWDH/rr94Hb7nEmHWONWWRqtWOONY1lDMjVaxj7lzVZg+dq8m9SriVQYQM2g
	 hzt5RlETYsKF+0LbbTpM0wnS3Q77ERpJIEw7GuRcLLMk8z2bgusF8Q4rUBHsZ9hJoaHvm
	 gRgUBse8x4/lqcoyY+4wosZwS8eRxNw5n61aEo+W21xHQtoeqSi9UBVN7IAGfH8TbQvt2
	 1/0dGIgSvhj1JzlePqPtF37GgZs9Qg8+EvuQByy1D5lV5K1y21Ois+mp7mfqvYFQORZhh
	 jsaFaCWATIRbzW/5/pBVSLQLwHhQXHPx3T32C/dbjvpUwO+3KHMuATZyrWAdyz42SOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=XtSsd5S3mZyJfwbKAYyHxHrcLYefyZdeGekCi2RfBHc=;
	b=VGNzJG18x30iWLFGhq4Ralp2c9xvhTI+vgT3lgNaaFl+S9UZb/DtYO3HO9/KzSj8ggwP
	 FU4fFM78q8KXndeC/rwlAlyHswQxveH2cV2T3uui4rdJynX3hv6Ojvp9d1ZnMViJIFllI
	 jEP3ex3AC/pieSe2zadBMDMz9zWWK48iM+JXqtVSeF0o/NzfKr9taDg3PlLvPDjAkYweW
	 KgXEq3ax5GG7ivj6fXabF5Zc7sSuzs/GK1464K0vGwOcXXSdNp27YmqAydQ6l5OOxQLwu
	 ArIAHpo3WqFV4y+5Cnamv25OddzsE7qwKWdXE7mU48kHHsGiM9pCbQL2HJjwqNU814A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hzN8iODX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.48
Received: from mail-vs1-f48.google.com (mail-vs1-f48.google.com [209.85.217.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C0E4606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:23:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C0E4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hzN8iODX
Received: by mail-vs1-f48.google.com with SMTP id ada2fe7eead31-7dd7897fa64so1049588137.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:23:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798046631; cv=none;
        d=google.com; s=arc-20260327;
        b=agyBeithW6xTuAHmhFN9txDddSKd39dmMqum09cBWXQPGVc9OHZHJ/k1N4bqk7zDLH
         2yEp2Pg3IABaoaDQXjVsYPfLGQ2l9TmSRADe1AkngnRJ/bz4J+Q3dVmFJ9ZFcx67AouN
         MD9tycnrh/ZICwDkqa5GEhcKnQR0sKB3QSnDdrK2/x2+zO4WZ4YZ9tsLvQDCk/k4D6wB
         UkQoTPNUKdr2emlVAQU8sQVHAQzXeKRhH9qhKiHJFY4viwFC3gDO1XsJDmLOnnnqBuLx
         PzE6zUs4c83uWNBCEr1c9IJno2q5oHfUpogRVg7wgVfvLHX+0h6szdprhNLP4XXEb7mU
         0CcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=XtSsd5S3mZyJfwbKAYyHxHrcLYefyZdeGekCi2RfBHc=;
        fh=rUxc8iBpWi1hNR10fs0Fh+JcGNqbbJR4cb5frQKdTas=;
        b=CndYuPiF91kGDzRozVHMxR+HEZ/O6I7LGqB7xAyf7s+c5NxodZXv8/t+ob655RXvLO
         VRkD+2RNSjmyt8AZ9bDbPEgfVwDTpy8WPGFU6855XfULGH4wuGEprAnqgFN4ST4v/d43
         qqKY45COuVOCyQpUHtEV0bmi0ZG4DuXh+WfUAvgjJjxQgRAF6lPDJmtvjWgmaUYmQSKm
         5ug79STSl0nM2BulhMJ+HD95G5xIGtyeK7mW1FqQOsHux/lbKGDZYKZuR8bKijEEzpTD
         5twDQ4V1rj/vUa98F0nXHN0LixAzr9SWYDK0zIqGzELM04SktFATwqjxSxkICW07Psvj
         C5kQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798046631; x=1798651431; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XtSsd5S3mZyJfwbKAYyHxHrcLYefyZdeGekCi2RfBHc=;
        b=hzN8iODX8qvTb7FJoIxUkoYtbl4huhIdOchOwnAgndYMGcc4Dm8VBKagejoD8CHcvT
         6MA7CNTDsDcMYvSvPFIDe63oV83yLOx5sRF/NNh+pmtFwYjoE9hp+C853FAPbeJj8oXL
         HYdjBcS55vvBlRvIDEn30SaJpnh6GDrkVm5yTLKTJi0ti9srLqGheE1clAmh5wlSeEHe
         V6fycHtrNIkZpRaIIY3UBgbJYHY/gDK4hASyB6p9oG+WmoygwggVz8m2HA6DDOIboFCK
         ARWtrx8Bbf+hdeXPWsdQgO7eEoaHI6dDGd0hOT2kjnAyiqo22TgDIlrU3y4LiV1ber5n
         3R0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798046631; x=1798651431;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XtSsd5S3mZyJfwbKAYyHxHrcLYefyZdeGekCi2RfBHc=;
        b=CbjW52UB68jKR/sXIBXk38NkGoB8M07+oDm7GwWEqX6XZQPHP5GwvhTgxpHhLouNmp
         lBC39BHpKklUBlFwqL1v/XUoxefvNrvBKqYpx9sDIgHhZvP9J6b0N4q57z6ggw6M5auL
         6FljPefq5YPcJc/VhabLuJnpq1PUaBzxpQwoPMokptCnXGGA3VdNg9a5Rf30KiAHQs1g
         KhHHYLt9IOAQGr9/YLa1ksN2um20bQwNMIxobGSEHrKilEatvpG8mlTE6+9Z0xeHNsvt
         6xq0Ohhags1Z8FTaOxuT0Y0rI+MjRDQCrMd/psYSbwFgovjZpu4QGOITASR/WF5jVIkY
         O+gg==
X-Forwarded-Encrypted: i=1; AL+hErGQLGOgwR2GoBO43lDlAAw48JIthRc9oP316uttwJQZVfyZBMcZMwsTEXsOWTtsZ1SAETanWsvE1qXLQCM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFs9tmNjfL4qvDIQDAxmYNicVrJd2Zx9TO5xq14oHj3m9TqJ+dA
	kWJ9kytC7s8CKhYkMqCn3vsS+KqmZ3+y/HIW3dhUn6Dga4DjOTOeeCGFNbppRJc8TAuZxhT0SOB
	4gwYMEs+PQ2RZVp8t1BRsfeMeQS8Dwgs=
X-Gm-Gg: AZFdTZcygkR2yS08in4kYc3mkRODvzHZlph3XqY8yEd0ejYDrhtR1U+CsllVKUZRvwj
	tPsLwBvz1fDJ3nzlAxUBPFI3MjgelQVroxlodBI7USfhv1kh4zLRTjYpJkZceAeEZA0uZiX/maN
	hpwIJNjkkTKf2cQE1gCw5whRuQvuJRGsUQoofMl+/5WnR48+epgJPNnazbdMQHADFYLan3buG8f
	ilieVNFHKsiIOpsF0To+liX3x72sIDaZVdbM9fKuNwCwFaukQVdMCXdhr4/xuLDDLtWMCgME1Ex
	86hqR5O8bmuQvLBkPM6IanlqCujtEUwH+71uWm7erM54fnDrFIsA6JGNUcP0r0VCvdMFcJm0LS2
	yj9qDJqeIf8Ga4euXaUmoTXp3tSyfoI8XmNKFsBYIZKSa7o7l0Nt5KyJbKbAC+ik8yeHEHpLNCm
	pFlzmQkCSTm4Bw4jEgtVtOCL2PmEkrrAwTc6xYZrQ=
X-Received: by 2002:a05:6102:3e84:b0:7db:b79a:47db with SMTP id
 ada2fe7eead31-7ddbffe5f67mr2652899137.10.1798046631081; Wed, 23 Dec 2026
 09:23:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222201106.1923711-1-julius@bairaktaris.de>
In-Reply-To: <20261222201106.1923711-1-julius@bairaktaris.de>
From: Christopher Griffin <christophergriffin05@gmail.com>
Date: Wed, 23 Dec 2026 11:23:39 -0600
X-Gm-Features: Aa3M54pdSjXxbRgZgPq_f6YUvBl9QRvaalNcHAjU9S4Vsus0bvMUu6ngBU3iOaQ
Message-ID: <CAKobHXD0bAM_Wt9-YH05_P=QAzsD2KNWP9zrimkm2M7HWZ6ZLA@mail.gmail.com>
Subject: Re: [PATCH ath-next v2] wifi: ath11k: report TX retries in station statistics
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: Jeff Johnson <jjohnson@kernel.org>, linux-wireless@vger.kernel.org, 
	ath11k@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>, 
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>, 
	Tamizh Raja <tamizh.raja@oss.qualcomm.com>, Nicolas Escande <nico.escande@gmail.com>, 
	John Crispin <john@phrozen.org>, Kalle Valo <kvalo@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi Julius,

I tested v2 on an Arista C-360 AP: IPQ8074 (AHB) on 5 GHz and
QCN9074 (PCI) on 6 GHz, OpenWrt main with backports 7.2. One 2x2 HE
station (WCN7850) downloaded for 12 s per run, and I compared the
change in iw's "tx retries" with the pdev mpdu_requeued counter.
That driver carries other ath11k patches too, so I placed the core.h
and mac.c hunks by hand; the dp_rx.c hunk is as you posted it.

On the QCN9074 (160 MHz, about 1.3 Gbit/s) they agree in all six
runs: 22001 to 29649 retries, never more than 58 apart.

On the IPQ8074 (40 MHz) v2 counts too many under a full TCP load:

run | tx retries | mpdu_requeued
TCP, 4 streams | 3379 | 2262
TCP, 4 streams | 3353 | 2250
TCP, 1 stream | 2675 | 2080
UDP, 300 Mbit/s | 899 | 887

Five more TCP runs were 28% to 79% too high, and UDP at 100 Mbit/s
showed 197 against 184.

In the four runs of the table I also summed the TLVs. The completion
TLV's mpdu_success adds up to less than the MPDU count in the ack_ba
TLV (HTT_PPDU_STATS_ACK_BA_INFO_NUM_MPDU), and the difference is the
excess, exactly in three runs and within 10 in the first. On the
QCN9074 the two sums were equal. I don't know why the IPQ8074 firmware
reports them differently; maybe someone at Qualcomm can say.

Taking the larger of the two fixes it here:

acked = usr_stats->cmpltn_cmn.mpdu_success;
if (usr_stats->tlv_flags &
    BIT(HTT_PPDU_STATS_TAG_USR_COMPLTN_ACK_BA_STATUS))
        acked = max_t(u16, acked,
                      FIELD_GET(HTT_PPDU_STATS_ACK_BA_INFO_NUM_MPDU_M,
                                usr_stats->ack_ba.info));
if (usr_stats->cmpltn_cmn.mpdu_tried > acked)
        arsta->tx_retries += usr_stats->cmpltn_cmn.mpdu_tried -
                             acked;

With that, on the same radios (the v2 column is v2's sum for the same
traffic):

run | tx retries | mpdu_requeued | v2
IPQ8074, TCP, 4 streams | 1839 | 1839 | 2928
IPQ8074, TCP, 1 stream | 1908 | 1908 | 2504
IPQ8074, UDP, 300 Mbit/s | 972 | 972 | 992
QCN9074, TCP, 4 streams | 28598 | 28596 | 28566

(I ran it without the final "if". No PPDU had more MPDUs acked than
tried, so the "if" doesn't change these numbers.)

There were no warnings or firmware crashes in any run. With that
change folded in:

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1
Tested-on: QCN9074 hw1.0 PCI WLAN.HK.2.5.r4-00683 (AP vendor's build)

Tested-by: Christopher Griffin <christophergriffin05@gmail.com>

Jeff, please drop my patch for the same thing,
https://lore.kernel.org/r/20261101-b62-tx-retries-v1-1-c00d4e6e2739@gmail.com
I sent it without having found Julius's. It counts the transmissions
of each MSDU, so an A-MSDU counts several times: in the last QCN9074
run above it would have shown 184403 retries.

The tests and this report were done with Claude, an AI coding
assistant.

Christopher
