Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795924440;
	b=5UKWTC07ay0Ui7ajNm3KXEL3fFbFpwBznrkzYxFIsMxI3JClwynQkFElwNZvshbKPvq7
	 idfym4dsHRP7hVENw2caqeXY8Bcpc9PbMwPeLCJS1jISRS3gVApTjpqn2xl+CsXzrdHDY
	 VokefkSUH+0p4ZvNT/wpVD3MnMBCuuB89KWoBfWUK6PEpZpK9VtveR7ot3wR5KUzeJDj4
	 ZZZ0SdZyp9M301QmvZsBu9qfGU9oeiGvCbX4bigqeaUGyHFa6BsCGANTSsDgM5q3VLskD
	 EXMS6G2VzK7dArtRT0X2acQ6ZpidPOEdzAmCosemmBCq4ZHRgQOKa6oarmB07iMN+ZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795924440;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=G6rXwO+Cvsmxzkql9KXZdFE606rMztFeTGHWyEXDUd4=;
	b=kmD9XTVbutKxcSSIL6CbBJ+qXTohE9NZRJp5FjzJzz7LlZjmS/o0AAp7MsUogVwUhQLg
	 Jwqm9xkArgxBVLY11nfWkoODDgF5R5RfMRouM27jKLxqXAmNu5KFVbeftd3v4dTPcbhI1
	 kW4WP36IzG9l6vg/3pYjww7Ae3sZj9jIRb03Ap1NOic4bCg9NvjAOT8CWZEMDU/z/OOTw
	 6kjO6uLbfGuiZeE9ssHfvtV1E8ORA1SvB7Db55k7QuLB8cAVbHbTJ2lSIJN/6Yyc6hQ2b
	 NlAInea8nAorwWswmYopQ7oyM/tZhoJcogf9eHR9PgmCiB0qaFDX/ro40m/13pPLBnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=opr8JQL7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eWbo3Z4b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB960606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 03:53:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB960606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=opr8JQL7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eWbo3Z4b
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AT0GRLx1964602
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 03:53:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=G6rXwO+Cvsmxzkql9KXZdFE6
	06rMztFeTGHWyEXDUd4=; b=opr8JQL7DM2MoHs5BO1eJrzC9IyRXvuWVXgvT2qR
	J8rcyb7bcGv9I2qYqbni9cfrW2oyCK2fFG8txHEEn1qgVUl5fh7NtZ6Pqm1hZd8Q
	h402DnywNFusGkGPUq4cD1bebcD9HVLr0yKT/27d6EXVWdxME44gbmQOs8vIjDzB
	b8lkgxvXNvNTrNKX4xvRFn73jcXVSKr5/fGdG0Ju9k/O9EPNvoy1KoNcW/QFDPIL
	NwScQs6gPiRVYJHNAmr4V0BZTWNXM28hTw0HHVDncN3yS6xjqrHWEssCz/1LHbYU
	G7r2zQ3zvZHwiTFceEtInNqugtmSLQ+T2UFkgYa+bV/Ntg==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qb7a6wc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 03:53:58 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9211d51dcefso168329346d6.3
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 19:53:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795924438; cv=none;
        d=google.com; s=arc-20260327;
        b=T4757hwlsx6eeAO71zag2DIgMEK+e28LLK9PzakR5zHoggo5DRU9eYYi2MH0H/Xb3x
         WEQ/ci+NFVR05XPbh75Sb1yd221w/nixP/Mb7g/GHoT16ofzvgAzEkTyZ4k1kZYrhLZU
         84m7OGs5tDB6if0Xb8C4OfIKGIVi4FVq0qAw8avZPRN+5bMLYH6scTjS7fL8WlxW47jK
         QrxjDaD4zU90NPzYdZE8m8abQ/pkEgFp73RmDp6u8kQ6E3khgrInNsmhUSwi+awY++Dt
         GwUFp1/kmJoLS6Wjz2PU/OboEqS6wkLeMJ0vxqQV012nEoHIF5Q3w6CIhmDznrxv4MPC
         dL2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=G6rXwO+Cvsmxzkql9KXZdFE606rMztFeTGHWyEXDUd4=;
        fh=8M1YzgIsUlghYmwrtGYyGBsxvzSCICLLpteUTqFb6uo=;
        b=LFBbUoAPy/FKY+eZk4W34stSSDZsVRSdBeLvxoMXweWAnDwV66Mi86Ud0nWc11aVe7
         ske+I/Yh2/4+VfkLARDHdPsus67M+QjSqBGnfzHOrPNsHPq/hqnp6AZ/oHfJwwGdznPs
         d0qoCjcS3goQ27L39+DhVjztHrgJ03FPo1ZW6JEzYMydP87hJjTO4CZwyOuJYMES0FXi
         tIxHiUdwdw2gZxQ69NtXWXTH/usQHM7buIyVDnyBICWdjuHGlr/JH3yOQUWkKNPdEi+v
         dKIQoEEknNZkzasNVOYPuWwWXp7H34abiFrH8qugqc33B0TE+2GiAkai2vysVSBP2GIY
         hOEw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795924438; x=1796529238; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G6rXwO+Cvsmxzkql9KXZdFE606rMztFeTGHWyEXDUd4=;
        b=eWbo3Z4bsnj/yn2VQfS8CpaV9b1VQyTNqM5La7xbDjbv76Fj+fI+6SLjhI4exliGeB
         R6krp/EZ7HvftvCcuoDGP7cxma4kiPynzQosSFrDaGXMintSCNlVKELXdPMgCeyra9kY
         cLDDJonjQxmZTYq31hPhakz4UuRFBqMx7Yn2M0nzYgH93OPtZW4ckN9a4eHw+esnxtKv
         obmTBFWcDwZ/nFRRVVpYDUlgSW+yjigrS3M4x5piU/nlNMpcFeLXh2SK9Q7HMX3AX5Tp
         eyud4RhPQI0aeqHzD10KbTO5ewo1uSFNFCrOAzSs9bbji6AI2ewF/BPiUesFG+dsvFt8
         BXKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795924438; x=1796529238;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=G6rXwO+Cvsmxzkql9KXZdFE606rMztFeTGHWyEXDUd4=;
        b=H1a0s5iNW0H4d8SGTQrYpH46lhdqbWadxUVL3DgHlvT5cKSjD3EW+DIoTUfps/nVa5
         OVVghWRAF0Il8w1BjGtkLl0bHJLmTwYW7xENaLRIO8C4wPP7kHiKMhYMX3D2f8PDdX98
         SUXx0tKccileQDrGtLpKN//sNcvI75xuqs7ZdUZtyqz1co/cFFDWq4XUQoSURDcddDL9
         A1LdsF4FhVC4OhCMQoqGz5GA0iI0odHt115YRZxLH73RhzqYJnlLyOhF9wzsHWY9Sh/h
         3JyKG852eyTfCHUVOp7gwqNX1bOa6D3o0JW2M1SlepNHr6CQjedda1RiDHsw6HTSiDqz
         z/Ng==
X-Forwarded-Encrypted: i=1; AL+hErEyrzSJNLTbkVW8ZW047d9l/DJc0grRPxc9FJi4K8nL89mkbmOufuJCkzgx4wehTPII6YpGVTuGUPbBHDs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/AXypEM4tvNpSAHjxv3BrpIEGbU4gw5qPKxQn5cHEZt/4P7MXl
	PLKUVIa4ct26/6w7CKEDuR8/d/bOwr59a/dtq704t3EfxIqY55ciKrp1qzeNF1DNgXyuXE5mtR1
	G7KP9UDAFvG+Rw6PPkrRNAxca9SMaRs8ADmUthX89co/u54AI9hhD/WjMWeWOLGd0MqDyHm340W
	X+bItoUqQe5dy7Mf6HVtnREStCSqpqrSFt2jurvaQTJQ==
X-Gm-Gg: AZFdTZcdM3Pm6Fy0MUMcbovIGIZ7yz7vlq3c2n7c0ZhvHB9UHN1zyJbQyMzCmQLs3o+
	464n+Af8grZcmf00S4u3hcA2qItOY4j1K+p0lTHT6qk4HS/NnUFLKI97BlHD0kLY+YBgIo9vqk9
	8VKdX7kijqEx9wa8+cpF6ypIEkjSg3z4/mgVK2zfp6+b/abMKEMJ+GIWAA9u9pz+4Yt1mb1qVri
	3NRv+nmGshkl76mog==
X-Received: by 2002:a05:6214:2403:b0:921:7a22:7bd9 with SMTP id 6a1803df08f44-9217a227ccfmr278244036d6.23.1795924437688;
        Sat, 28 Nov 2026 19:53:57 -0800 (PST)
X-Received: by 2002:a05:6214:2403:b0:921:7a22:7bd9 with SMTP id
 6a1803df08f44-9217a227ccfmr278243946d6.23.1795924437286; Sat, 28 Nov 2026
 19:53:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261116040049.1795610-1-anup.patel@oss.qualcomm.com> <20261116040049.1795610-5-anup.patel@oss.qualcomm.com>
In-Reply-To: <20261116040049.1795610-5-anup.patel@oss.qualcomm.com>
From: Rahul Pathak <rahul.pathak@oss.qualcomm.com>
Date: Sun, 29 Nov 2026 09:23:46 +0530
X-Gm-Features: Aa3M54oLW1cl1F3yYWyJip_YFZ_g9jTg2MSslSQ53gNWXMFO94CanDo3C7Q5TiU
Message-ID: <CAFR3w357Qa1yk+Xdk4nFvaw-E9L53ieMyadanaZLqNivYPA2Kw@mail.gmail.com>
Subject: Re: [PATCH v2 4/5] mailbox: document direct synchronous transmit
To: Anup Patel <anup.patel@oss.qualcomm.com>
Cc: Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>,
        Rahul Pathak <rahul@summations.net>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Sunil V L <sunilvl@oss.qualcomm.com>,
        Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>,
        Atish Patra <atish.patra@linux.dev>, Anup Patel <anup@brainfault.org>,
        Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
        linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
        linux-clk@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-ORIG-GUID: xXA_ab3VYBNldtkzJsWMtjmWn9fYK7SC
X-Proofpoint-GUID: xXA_ab3VYBNldtkzJsWMtjmWn9fYK7SC
X-Authority-Analysis: v=2.4 cv=VaBir1p9 c=1 sm=1 tr=0 ts=6b0ba1d6 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=Wqm2jGcPuPds4WAVobwA:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDAxNSBTYWx0ZWRfX633Q54Irxl6j
 SDU2Y+FqLSWZYaTAkuV/I+Opzh/HcKRKG2npP8Mrwc9nf360salrvFSvmaEwDnUPjQwigQqtKg+
 Ca9rI5t6DwSXLnmF++22l+Ur2Mu18uo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDAxNSBTYWx0ZWRfXzEaFYilobquF
 Bo9swfioj8npNNlydkiUQYLgiS8VUuM3JwhVxHWUO5IYeCHg25MEl22yzNzZJnDvKC9yAQN+ZLU
 oxo5NHEIvaHKKcsMoQOppcrwOn+zKFgfojvp8VQqxbtzG9oRgUlxHAfaV2R/k2cqGsYEgN0a6tQ
 4q2BMuRKFCstg/OpjY5jJ3rJzVWCDZVRMuy14jOjkXnrbrPPmDed7tcQMhIGXsaKNg7znJ5lsPn
 WMztAv4jbaXcwNPIWszzibJmT822BKEYPBswjHojZPZaxiMRQoLuk6NURiA7ZwzL2WPD7av8m6E
 gOdy/pUyXmDOMOGs1oMwf3lRxVHaInk1K1ceBCc9onBIZpO/sjVuMdYx61fga+mABbnJu/qZ7Ld
 9Mzvy+UkcvPL3k3VTLcYgZEn+9PMq7lKdUZiuqkZV+5PqMuIDn1/VXYENtJQK3B6BzQVdidfaM9
 Xl94BBligSOan3I2zyQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_01,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1011 priorityscore=1501 suspectscore=0
 bulkscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290015

>
>
> +     - Unchanged; it only reports channel ownership.
> +
> +Debugging aids provided by the framework are
> +``lockdep_assert_not_held(&chan->lock)`` in both direct wrappers,
> +``might_sleep()`` in the sleepable wrapper, txdone misuse warnings, and
> +registration-time capability validation.  ``CONFIG_DEBUG_ATOMIC_SLEEP`` and
> +``CONFIG_PROVE_LOCKING`` catch controller bugs that the framework cannot
> +detect statically.
> +
> +The KUnit suite in ``drivers/mailbox/mailbox-sync-test.c`` exercises the

I applied this series but couldn't find this file, is this a typo?

>
> +capability matrix, registration validation, per-call results, multi-CPU
> +concurrency, hardirq context, queued compatibility, and free/rebind.
> --
> 2.43.0
