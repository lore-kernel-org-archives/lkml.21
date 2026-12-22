Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797944098;
	b=X/G1YEM/yHbuGocJOeblPlngKrAnclhBQS4etoePLzVBJAJc0T3PnKqT3pR5pZobjdL/
	 VlqEcWyejlc6PF71Mhwr/it8xzNEeZdK8uCQGoTEsnCykeYl+VhDke75ZRjnJItPnxJxn
	 iatM7YWkzxPdiQjwva12F/NHjAqLcXMApmvH7NYxBK7qmO5biHL/F1lcznw09cU4wFDTB
	 mIzP/Tdv4NJuNlLz8YzpbP/XDZF5gxzJcaBcaK8HEWLUt9s6RKffkEVFK0W7bwtS1vgjv
	 /OlyHjCGMTJjYtDX9gFU0piT3kaFM8DdfeV3ZtdABBPxv/8kSZ0c+FI8TgVc0h1lXYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=aTXTjmmDLcZlqLriTFqFMbaJMD3Vk+JGqsAnW4vCwa8=;
	b=wy7ZKJGiIg1Q/C90oAZoe4pYzGvd6ilUzfsVssd9DnAQiaTfP5+9WgRZc4F41Jm7uqGl
	 VrCi2OXlzDjXCaZ7FQ3z6IBELqT7SNYTW95Duv/x5AdGqF9ZOQmdpyEB58CJvxYuLzpD7
	 uJU54ZJl/rQAV/efcVZoh5GZyvzyIkZPeSreA0ujWOkhAX795AfavsfK4Yc+/Ckv0XV7l
	 HMRkz4laBOZMsaWkkVLMC4kICWCYsa+TXutM8CIKC+fpJzlfKpI+UefHGWf5P79zQWczR
	 tfLfAj24QRswa3R1QTnaCX+tBit4NV9FOBMAMYpxisqr7kXghu5fi6KO1OhCByIF/3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="as/10FvB";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D7A6606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:54:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D7A6606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=as/10FvB
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b8ed09eaa3so6699287b3.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:54:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797944097; cv=none;
        d=google.com; s=arc-20260327;
        b=fTe7LH7kft2PO6Ee7uvdRJtRWjHHUNOUwV0FmgM/7HK8jQLZJ6SphEJhLfTtnR/Cep
         Il93a5wbQ4dQnATbmPcoE8rLkMf863Q/tK5adQIfflaAnRNZZtxiqy8S8A4ZNEclPd7R
         hZrhe+g/mHNFzl8Pc2RXeq+12i8h+kLp2CJ2hLcnAoYh9ln1l2ou7ErGmyogkGwMsVfZ
         5kbC1WLQ8ISjgtrTYGAwhuqgZgH4AIDAhtdgaBtRHhmKBZqD/RbrSfpJfc9XFmF4I1dn
         ONRUhXv4W33TZXn3ffVdJbrhXm8HzhIcfmkX7RMUVlRTYtao274gXaCdrT7j0dU6gZra
         Qt0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=aTXTjmmDLcZlqLriTFqFMbaJMD3Vk+JGqsAnW4vCwa8=;
        fh=z6keSsqbw7PDm1O2c8oE+vFTDjfZNR3DlGkDjEqe4jM=;
        b=QAywtHy9b9nvSVBYo/IVnmrI+Fm9LE3rc35tG8nLkcvcmLDLacw3TC/bdxZmKDlc6h
         SV4bRTHjDgs4t4dM0YRjQVy1nq5Nlj7O4nO122vyrcVfxdISwz5LYC4yTiwGVSeUvsfR
         T92U1L5uPgwEqnU0PxETGfSPEqSyIPkVyWgBY91fZ6RxnH8ItUO9YW5CivXBj6T9yobW
         K+AMecUlSzjxH72c+8bAKAykxAEqKRghqopLDBbZ0E/S1sOfntPNRNVnn8x6dJrZB/xP
         toL1gRtbOKYnMqmnkGDM5b084r6FoDR3CsXRhQRwr7OYHSg9lQck9MyVoxqPboXz0shU
         ZOxA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797944097; x=1798548897; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aTXTjmmDLcZlqLriTFqFMbaJMD3Vk+JGqsAnW4vCwa8=;
        b=as/10FvB1IfE8ElS59bEVaXJvTbNTf1S9lvSARQV66kNYVaobLfd7Sh5qQoO6MR11P
         V2EEktMFJaisVjNBBPhlGdoJQnq7VZGitDvd44/y4N4jGcvLAREKi7fT9fM/Y3XHBE/b
         pTH1ioKAho/st+PJtVRKcNUzmvUhJRzJC7XlZmzrXkOmtwm6aSJOifVPYH6eP4YSyUjA
         MFc72F73VwKOanuZrqEktHoGSHZwZgGIdID8UzttRDM66uhUmhzPL79RZ0q4R7SCZWpv
         9EvnMvcF3dt3fuD7/08d84ipP9ihFB+27XuN6ECvFI7LQLH2altL7icOPJ1wTvYDu+UA
         yC4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797944097; x=1798548897;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aTXTjmmDLcZlqLriTFqFMbaJMD3Vk+JGqsAnW4vCwa8=;
        b=PYCDlG4vaJBf37/fv8UeruwfNLU6KIyU6Ta8onPhDxgX2RJZlt4FblLmFOORwpmMGj
         UuvXYYi93AMXxgc5LeeqhgbGp3L1TwJD0GNXh9Mizu2BlXbraLjO/8K7yeUHf2gZE0tw
         2cNqfRahg0e1yEInG7yuSwnv3Cepf1ZaWSf9hACUi5iYbXri+gBuN6/Uz0G7dLl62Xmy
         CE38XxPrTLeTb/RAKAqySOblzTGSrlX5Yil5OT5jyCIeZS3CPRYvoEt5V8vhKLE9/zzH
         BJccdrGxoEQSAUxvLI1RK70b8oXIHTfMClmDJdqzkL2HKR7qpRIqopkF/vKLV6Ygbn9r
         VXeg==
X-Forwarded-Encrypted: i=1; AL+hErGouloBcZAaCwoqwln9IkPQ/Bx/PS5bGPE+s3uV85wqwt2LYSJiwi+lbS3Scmy0c9jjgu25r1AIHD65xnE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEo0EOOoFczaMHGDawEvUTGfM3pFhwqhHkmoTewKMctlles4YKI
	KZsnnKWLTMba+Ou5FEIKNyMA8BNToW1r2mM7LJ+E2aIrfa+XscdGXsLR6soSxQkyxkPkbg+FQ3s
	OfFRekQ947cVKqYioaWFItbS2Qb9bT+g=
X-Gm-Gg: AZFdTZc6FhmCHbgH0hCpOBirIHF3VADG9IwFMjGSv5mVFKuaY460MekHxbjDMT/vifM
	R8HynzgNKJd1kcytO9r1d2WJJWUK/EkMJ4363/9BhtYDSFQJVXiWEbHWNQzhxKvDoipTOhZoAlu
	UzAmTpPDZDmPC99WjdDd0vq/z7ZixLVQ2mU1IHanrQU8YqoMpjQ2T0Kyw1iD6mdkTO+k+XDUswl
	f10BlwojVjNUBkbbAAaaOunjAUkQEqwa0XD2HThG3bGTcAny9pZu8KwSweuxxxrdrltw04Xuyf1
	11ZLsROUiUcuJOuhPDs+owRtiJtF7sXnMglnDmBTU9j0Fxda9h1GdlrD54o3dHzKHNOnSpLCZjI
	N0xQQIScGZi3JsoZwSPF4KvntO2pFqu69obe3XpVerbYE5C5R4zw6Evd+aCKLC3tIwHnHgK6Wk/
	kqgV7AvIqbmOrEC6KO1Zm8dGIodMuoqWRIRgxZFRQVbCui/lCG4dDxVwj3/9xzcId7gLlnjQRo
X-Received: by 2002:a05:690c:a211:20b0:8b8:ff13:ff with SMTP id
 00721157ae682-8b91938381emr4160307b3.44.1797944097243; Tue, 22 Dec 2026
 04:54:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201213534.343361-1-robimarko@gmail.com> <20261201213534.343361-3-robimarko@gmail.com>
 <0c3fef2d-8875-496c-9876-1643f1698b3e@oss.qualcomm.com> <CAOX2RU7FViZPh-W1-_+jWKCE7x9Xk_6ii9800JSWPSrOseRL0w@mail.gmail.com>
 <p4jxhr5ezmxi3lqtiof5txfzj2rt7xu5pmqlyeo7gjc5nrdkin@iionzgtkyeq6>
 <CAOX2RU7aPxV8zPUE3y4AVu6F5Bre0=m+ci=NtwcDbcvZJcY9YA@mail.gmail.com> <yq3loa5seu5d7bmuykjhwwbgmm4msqyynz5vhtizeejvuefvsi@wursfkklnmst>
In-Reply-To: <yq3loa5seu5d7bmuykjhwwbgmm4msqyynz5vhtizeejvuefvsi@wursfkklnmst>
From: Robert Marko <robimarko@gmail.com>
Date: Tue, 22 Dec 2026 13:54:46 +0100
X-Gm-Features: Aa3M54o6L7Tg_WnHDoNclSKv0qXCKsIm3TgMcyEV1fzAxDsrtys2dnOjbjp5_04
Message-ID: <CAOX2RU4YwPFqGmCW+Hh3AS2V71L=PkeWMdmFQZb+LrGqe=JKVA@mail.gmail.com>
Subject: Re: [PATCH 2/7] pmdomain: qcom: add CPRv4 power domain driver
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org, 
	abelvesa@kernel.org, ilia.lin@kernel.org, rafael@kernel.org, 
	viresh.kumar@linaro.org, ulfh@kernel.org, lgirdwood@gmail.com, 
	broonie@kernel.org, angelogioacchino.delregno@somainline.org, 
	devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org, 
	Konrad Dybcio <konrad.dybcio@linaro.org>
Content-Type: text/plain; charset="UTF-8"

On Mon, 21 Dec 2026 at 15:39, Dmitry Baryshkov
<dmitry.baryshkov@oss.qualcomm.com> wrote:
>
> On Mon, Dec 21, 2026 at 02:52:16PM +0100, Robert Marko wrote:
> > On Mon, 21 Dec 2026 at 14:47, Dmitry Baryshkov
> > <dmitry.baryshkov@oss.qualcomm.com> wrote:
> > >
> > > On Mon, Dec 21, 2026 at 01:12:10PM +0100, Robert Marko wrote:
> > > > On Mon, 21 Dec 2026 at 13:09, Konrad Dybcio
> > > > <konrad.dybcio@oss.qualcomm.com> wrote:
> > > > >
> > > > > On 12/1/26 10:34 PM, Robert Marko wrote:
> > > > > > From: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> > > > > >
> > > > > > Add a power domain driver for Qualcomm CPRv4 controllers. Read
> > > > > > calibration fuses, map OPPs to voltage corners, and handle CPR
> > > > > > interrupts to adjust the supply voltage. Expose the corners as power
> > > > > > domain performance states for CPU frequency scaling.
> > > > > >
> > > > > > Keep controller and SoC parameters in descriptors, including callbacks
> > > > > > for SoC-specific OPP selection and array power mux control.
> > > > > >
> > > > > > Based on the CPR3+ driver by AngeloGioacchino Del Regno and Konrad
> > > > > > Dybcio.
> > > > > >
> > > > > > [Konrad: rebase, a whole lot of cleanup/fixes]
> > > > > > [Robert: retain CPRv4, remove CPRh support, and adapt for IPQ APSS.]
> > > > > >
> > > > > > Link: https://lore.kernel.org/r/20240708-topic-cpr3h-v15-9-5bc8b8936489@linaro.org
> > > > > > Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> > > > > > Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
> > > > > > Signed-off-by: Robert Marko <robimarko@gmail.com>
> > > > > > ---
> > > > >
> > > > > Dmitry picked this up in parallel - can you rebase IPQ support atop
> > > > > that?
> > > >
> > > > Hi, I saw the series, it should be possible to use that as a base
> > > > instead, but it's going to need to wait until after Christmas.
> > > > I am worried that it's going to stall again as it's quite a huge patch series.
> > >
> > > I need to take a look at your patches too. Maybe it would be easier to
> > > land yours first.
> >
> > Julius found a decent number of missing things that he fixed, I
> > planned to send it as v2, but then your series was sent, so I paused
> > that.
> > The tree that includes these latest patches is here if you are interested:
> > https://github.com/robimarko/linux/tree/qualcommax-next-20261211
> >
> > It also contains IPQ6018, which was planned to be sent after IPQ8074
> > CPR laid the foundation.
>
> I'd say, please at least proceed with v2 (at least). Mention cpr34h in
> the cover letter and let maintainers decide whether they prefer pulling
> a smaller series or a 70-patch beast (making it to work on several
> generations of the hardware and also for both GPU and CPU has its own
> price). I have a few comments regarding your patches (posting after this
> email).

Ok, I will prepare the v2 with the fixes for your comments and we will
see what happens.

Regards,
Robert
>
> --
> With best wishes
> Dmitry
