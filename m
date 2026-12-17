Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797472244;
	b=AmsqEeBe0SBIa6C8j/MhaGMO52Vd+I5bgnPSjkkRGz3PmRFNy1oPPqN637HndpsMJpDb
	 4U5blwYUJtmjDoikYA648BXps8vxZwek2k5tWNN3lwgvMHa/r6AjiCTnKUP3ip5T5YJNT
	 ZCi2bVYkBEmEXQ9cw5i7PfHZcJymaYlRpEuojaH0wARDZ8LLIamBKcBBTCJcMG0RCQ2YS
	 cwpm+ieyuMWGWzj/zk2o86oZCBgSI7jGvCTctXAXPVaFsks3XulIk80pLhVj1LD80Yiv1
	 kZe4W9canmOgkz+opwBIHJvd82K6b+0ScjhEM05KH+dnQPp++1vWKsDWyzViEQRh7Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472244;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=PtueAaZ5gEooOs7eu19EXGqqEo3JR7STcFuizgrH0hE=;
	b=Yi+SoYZm31PtlIYR7KeA7Vd1U/63e+Q7lIuMOsGDf5P9FOjTQWQU5DfFjrVhOf24hrx0
	 B9n1ljuBOAeqWFlr5zu/KRC7euKJsUNg+HmNjWY73iqwdaPn92bJHbKBM7Ydy1cGJlGZN
	 oUDnvsn3kKjurFOTXkHB0ajLUqTi0lRe5e6UuNPSM5vX/nUUpusU/F5lqrLUYfip9o/Jf
	 F0HGbdpRRaW4FnqW4ZGsE5cWM3PLWuxZPoZunkQnpW0clrmsmhHp1SSYhrbl50wzuhSDn
	 jd7qmEwLksCsOS9ltQTOiKG2WPE6xJFuWxXmhcnEGmqTArhHpIFpWeDNb3o+V6KcJRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=anDNax6o;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4325A606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:50:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4325A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=anDNax6o
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38a3a7cb097so316239eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:50:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797472243; x=1798077043; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PtueAaZ5gEooOs7eu19EXGqqEo3JR7STcFuizgrH0hE=;
        b=anDNax6o/M3Ss0nBh2Pb1eo3qMO+kcglpzZYESt0AqINhdSVNYhEGiP7nncXIussHK
         wsOGZJGqBAJWVnV/NJoU4tEMgPXuuJQ4DO/jA/SF1S8G7kxKX9TJ9ghgcT2OXVcELJEu
         BJ3JzMlz1uY4trVVzP9O2p2x17+ky4noC0UZIXO/wnAVnc+xq9KlLi25kd+fpMRxNTpU
         Dr70uqIXg03eLQT6OgzSGH7k8wCSNpkK6lEY1E6Gm+mQzu0v0gVK5V7iVfM308bBdcBx
         O+LUr2HQQzbctMt1E2Z7EKSgSSU/o9ph0HVstklmrZuhkOk9YHyqu0wgudqY+E6ukBOH
         7Cag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797472243; x=1798077043;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PtueAaZ5gEooOs7eu19EXGqqEo3JR7STcFuizgrH0hE=;
        b=dQVmtpmDsl1vhZbOH1fzQP4fwFSGozuZFsi/Ej52sjA3PxcKmnSnqkhKnR1FT4UUrV
         FIDbJGbIMn2fFFDCNeg5hduZ61TsE1Ic/JW6Uw/KwQ76jSygEO9QLO/rpAlcHuDOfTeJ
         fNcpWxVJOV+ryDWyeGWaPjWO8GS9/UdXSma/LMyNNGVSFwUlEXqxzfP1/iptO3NDY+ba
         pjx1W6DeQO7vvJ2Nw13UgKNdSgCxewU+OtHovILEtPLiZEVwMpMXD/No9Pu33TqEL7u5
         s2lBk0gxFc3O836h/PM7cXy9EnLrQJgG/2tnFHGlb8OHGj50BB5jAz7tG49BP2J6W+Cl
         G/nw==
X-Forwarded-Encrypted: i=1; AL+hErHftay3U2Necz8cW1ZUhAjzoMVCFpmWTc1WCLBGBLv5oxYB340VsVFFrpHz8iuhdZ/26l0VVCVVI4O5BU8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtRts4+uL3Da3nm1lnqsj+nPavTPawP1zRyAFIF9Un3PSVFU9Z
	5ExfKFpcq7DvwS+BnsytsuasMkGHsYreGIzP2zRlmCpi36kBt3/eVaEt
X-Gm-Gg: AZFdTZeFSXkp5LaBxnOHXMB+t1UKci2XdDrppRtssOWcnnm2LX/sY5YqpBYOwbtseWS
	AZo4fkSdj+Pib8+M5b54fS/t2eLI25Ylmi81JFcWddRU/GMh3gBNm/9FoJhp49T4J7TPSaTW/ra
	/OngfxVRmdcPb61b4QvTo4wYCbBXogLmOld10dSktjz0UN+NNwo4MEQZjK6hm0RMRtcaeNoFUSr
	6S9FuCFKq63UdV6AheAqLrEA/dCivZJp4XKdDI6TRUr4j/VoGy9nkrmaXgMhAtzDxU9G4L2nocn
	BXv7oHnZaBoIktQZv1cypfU4CZ41vLFWcZjqmby4YOtBgP/a6DDtIePjPKmkC6yyPcrYYA8ccnC
	HbpQ7NGzUVSYnF3S6Js12Z/c/o3dh1g3bYHg0kA0XW785veJhgkBKHRVIRoE/Au3Z4fJEtRBEYD
	dMJLcxHd/p/8ukTyGSUJTpMxQMe02mPMXNLEyx3aMz3ka5ym1ISYf9eQP/r7MctmA10o+H4MHwl
	UrVbweYVyZo1iCBugfSwqq7K/aWFykIvPLhOcH8bFhr+18Tza+fIRmndghbQMZWpF0OhDZLrT8i
	Ex1SOzI9TalI1h71W7gk8LSyEGBxuv21PO8h8gVG8MPB1YRckKrcFGRZFu/HJWA8NVfhiY/4xkd
	1/iG+qXbKEXVg3uYhupLc3jzoYIlN+/3VemEeqEFRkOghGvo=
X-Received: by 2002:a05:7300:3251:b0:383:600a:4577 with SMTP id 5a478bee46e88-38a72670a72mr199423eec.23.1797472243144;
        Wed, 16 Dec 2026 17:50:43 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b783dc76c5sm13976295c88.0.2026.12.16.17.50.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:50:42 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Devon Openheim <devopenm@proton.me>, Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Dan Carpenter <dan@pereq.eu>, Dan Carpenter <error27@gmail.com>, linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] regulator: qcom-labibb: unwind failed OCP IRQ setup
Date: Thu, 17 Dec 2026 09:50:39 +0800
Message-ID: <179747223965.1071602.8750526143817866418@gmail.com>
In-Reply-To: <282f437b-7072-4e94-bc45-11797b254f71@oss.qualcomm.com>
References: <20261201070615.3115855-1-shunsheng1218@gmail.com> <64f2d219-3050-4b3f-859b-72f59231503d@oss.qualcomm.com> <179730043802.1585171.5132603990452092294@gmail.com> <282f437b-7072-4e94-bc45-11797b254f71@oss.qualcomm.com>
Content-Type: text/plain; charset="us-ascii"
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

On Wed, Dec 16, 2026 at 03:40:41PM +0100, Konrad Dybcio wrote:
> Hm, it may be better to keep them then..
>
> I *think* ibb should be high on pmi8950

Thanks, Konrad.  I'll leave the existing IRQ trigger and polarity setup
unchanged for now.

I also noticed Devon's v2 patch for disabling the OCP IRQ while the
regulator is disabled (CC'd):

https://lore.kernel.org/all/20261215-b4-labibb-ocp-irq-v2-1-2cebe432aeb2@proton.me/

Both patches touch qcom_labibb_setup_ocp_irq(), although mine addresses
the setup failure unwind and repeated setup calls.

I'll hold off on reposting until we agree on the ordering of the two
fixes.

Thanks,
Yaohan
