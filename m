Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796225771;
	b=RWmyMpnMBoonOPuwqMHoukLfyrdMdvOVJa5e5ov9lQRT+Woj+71RVeyln5P3gNar1Yym
	 qe2uJL5BrHn8wfe8pfVSF3zP1hNyiFiAR+5wXh+1c8Mg9rYMzP7D1rph0eGfeLpyuuQiv
	 f/ekKye59UNolSQ/QzbvqRoQ4k666hEu0iwUCT/x3T2JcqhXfEgDAfCHodKuakm8Nech4
	 YF00VYC4Mt4lzzTo+WYeeAhZDBwW9EvxTmyE/HkoK8MoprZkOGOn/9QNt8A2E6VY/5Rt4
	 V9H1s0NbCFKBglOMc50FUigKplLrmeaj9t/K73U+zL4UIqYgwSp/NC3+6QwktcxCQRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mF9ZNXXw5A6+ZrDfX9V2jbMGN+xZB+V2IY+MN7ZMCEk=;
	b=G41TT1s2FcP/ByRvrIFR85fJn7snuJ2uaAn/7pCL7fTe+8GoDFDuXXkIY78V+lC7Rasa
	 CwPa3vr947ctsZWLoS7AGxQYewDDdPm6I98gZvpTXC++jSd1ThKT6sE0B6MsEPCBV+/Yd
	 7EnRL4xDf3ne/qSOu8Uk+nFpIhENmR1J3p6/K5CtM/74SRIVDVZUGyC3p8bkCzWGqOi6D
	 PvAG8v8wuOpUHXQaJ4H2cWj/pOShdMVpWnA+yZLZPdRmm3aNpxLsng7qBmx0ycoUhb/T/
	 PhfmyKPdJvVRMav6ks/hGIOeE7GdYYd/Wsbr0+bmEwdTBQiEI2Pc2mW8+jBEZ2WJkhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ifLSyh+g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCD63606A68D
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 15:36:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCD63606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ifLSyh+g
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-86288992de5so9472152a34.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 07:36:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796225770; cv=none;
        d=google.com; s=arc-20260327;
        b=pEmB70kbMUP32/bO6JLbnj7lTwsZFcLRW9uysYCB1FPK75yAAsSulLX9gv/JvgI96M
         OTEEw/3dcLgOfbHYwZGmjXKh6WojYeuSpM9EOqxPJ4ZFDXueDL3wyuKTbVqWhhcsgFov
         HkQ3geEyxn/zvMNxxfvF3nNRYzn4QJHfruaIj5srKVSol2E7rrdVG+Q2ERKtPgTEvKyA
         VsHPFMuc0QOOy2O73RNrMLqgqqb5Sw4qR/5ABdh/2Xo8PBDav/9xi8xXcVvsb9zNPH0l
         mBROjSWw8+1iQP4tRQjF0XX/LX+Iyrhpwm7hQmYr4AUxW7tco6yrbf5DUH3hCjSM9++v
         cF3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mF9ZNXXw5A6+ZrDfX9V2jbMGN+xZB+V2IY+MN7ZMCEk=;
        fh=fGzeoAXKuFwt9jFtjAsYY58cE8yyH0jrCfVqq7VbI8M=;
        b=hns/Yzco8qY7Axv9oI7Uq9+qwf8JQBwOfLVZtiBXDVyTuwcLgidUL84RMUSni3/HuY
         hK+YiF4hJx6VBYr+h6uwGShwFuKauFN/zmcnSHRJuxpfots0cYntIoaTxTmcIzd6W6n4
         sGcrn1bM0wInDwaGVfFp+Yykooo3avsWlWkVHLGXJFZzlDJ4J5H/+Yq7yLAmX+7eILUn
         8UQkJ9YkX224urWjpTot6NjOE+S48DpwCpF2+lhqYOpB/hnD1VTYThEgsAl46OihXSMv
         BKGjeEpZSjknDScOi/OgC8mm7YeXzcHXFPEHeR1p3UVHJu1FchMR1iwMriDBBhFzW7/k
         yKrw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796225770; x=1796830570; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mF9ZNXXw5A6+ZrDfX9V2jbMGN+xZB+V2IY+MN7ZMCEk=;
        b=ifLSyh+g8mRG6ZixceOX3sT+XY986KiXmCiFvmjn0xitOH4JkEa34S6uOczV6/CeyS
         8KrQRTOdCZX7uM0shBhwZCgrGttaBOyAm8wF7aJ5KjsJ3DhikY9XlqHZh1YBnbymn/ED
         Yq5HjT7s80RlEaNFsuF54xcIsG9XvmLxURF9Vd9QAYiP8jXBoL16rYdANu92YSpPZQt9
         Y/JFfRN2w7WFGp1vdYTdCL/c55r5ZRgC6qfV41TVW56M5RaCIsSOfbSIchrRMypDAgnG
         rhCVkI8lg0P5VbXRi6N++BfjW9ZqrsU/t9626G4QQjfZBNaqYGAT0Lfag27Qwgi2Ne6y
         7CYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796225770; x=1796830570;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mF9ZNXXw5A6+ZrDfX9V2jbMGN+xZB+V2IY+MN7ZMCEk=;
        b=0FnwncnKBd0h8TtoQIqWr8zn84xEks+MTkuUjDEEaJ02I/vqZBoNYvrON8gyiHTdQK
         a6juNQxoa/fO4kb9RiADDAnubTjcpv893tG/ApSsM8WGQaAhuigKEqDW8DTwO6khDGY9
         v4abqY+M4BhObU7tlpSVLidxXHS9EncEMs0H2KsSpUFovM7UVPmhkyPKLrqQs50l6mqQ
         oxKYo9zgcpDHn8/ObPKk10NBtZIitaKUVnspxC4pS16MshoQTF5MpyX9EzssmBwiHWlt
         ozhavQTttYyoQIUddebm5j8i1Rv6N1QCM+7Cel/mdMZ3G6FYiw2r1nZY/2k4LRnqS1zU
         BdOg==
X-Forwarded-Encrypted: i=1; AL+hErGzsFffJo7rQpz1eWzNCP6pzgiUcmvc7FOcrkiAYq11Rwa0QFwYMTKb5y+UqLKJtgH9KCmmh6QpCwUCT3o=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Z71O5ZGAVhZCzRTr7vT7r6HF5tnbB5OivFpc7QagKgkiB2Nk9
	MZFrc+mgIoSYKSRa0LqsRjNirw13jm/lnHMrTKtXe+01YbIndnIFF81g/uiKr5udGZk5PqaKg3z
	0VKONtqdu0+Wk6W1dClPBSC8JgidhskI=
X-Gm-Gg: AZFdTZdhxalHp8EowYRB5mITMIO5ElgOhOA/avnK3etvm4a9AYN1EDJWW1NsOaPvBC7
	7T+z88CCrkOGRsDlSeOK/hgmnnQlAE2PxCeg/1KoMeGmh2IME6sl2tpWhp8YXrl3D6rLubCd37n
	6+H9McrDr/aZfQ79p0V4EnaX4k/FLc6nHKU5CHmYVUsqOYDPtn4IV16hw653NB7CIwc//uoFKJd
	RQ09DrscVCTdMZ+bHRDbbjYuq/SXnqe8JeF8QX/iU3MUwuKbFhwXC0fIN9M5QYCMbWwOUMBylO8
	3xP0MZzWi4DuG4dhemGLkdq1BUSx6ObjkC28P98d4+4/3Bq5SFQ0/lGxxsKkC+RlvNNdLpdojCe
	gN814EGw7jPhGEBN0GRfcPFxG6N40TGGzs5m8Mg==
X-Received: by 2002:a05:6830:3491:b0:863:3892:70d3 with SMTP id
 46e09a7af769-86338927828mr25585775a34.14.1796225769965; Wed, 02 Dec 2026
 07:36:09 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202145543.121935-1-himanshu.bakshi478@gmail.com>
 <axAzp_ANsU0bbCqv@stanley.mountain> <CAGLmz9L4JCvb5chc2kyO2ZWRHQARYRZc7AnyL_mUzHMiw83zyg@mail.gmail.com>
 <axA5HMGKTQ-xIi7z@stanley.mountain>
In-Reply-To: <axA5HMGKTQ-xIi7z@stanley.mountain>
From: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
Date: Wed, 2 Dec 2026 21:05:58 +0530
X-Gm-Features: Aa3M54pzHRoYsPCusTA33-EfMr8m-5pHO0Ler2LEjscE8vysUY4uORrmbwz4kOE
Message-ID: <CAGLmz9+zqiY61xpuft93RzkH23r74U7-QGYjkzR-3ZKZyMGeag@mail.gmail.com>
Subject: Re: [PATCH v1] staging: sm750fb: add hardware-accelerated color
 imageblit support
To: Dan Carpenter <error27@gmail.com>
Cc: sudip.mukherjee@gmail.com, teddy.wang@siliconmotion.com, 
	gregkh@linuxfoundation.org, linux-fbdev@vger.kernel.org, 
	linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Dan,


On Wed, Dec 2, 2026 at 8:58=E2=80=AFPM Dan Carpenter <error27@gmail.com> wr=
ote:
> Great.  Have you tested this on real hardware?

No, I have not tested this on real hardware since I lack it. It is
compile tested only.
And the patch doesn't get flagged by checkpatch. Real hardware testing
is pending for this patch.

Thanks and Regards,
Himanshu Bakshi
