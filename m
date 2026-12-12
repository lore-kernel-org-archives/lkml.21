Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797112124;
	b=K3sQ90ZhDSK7xLtfoOFNf5nfBISVoqPfPmzX8M+CtWtDvZe/rdrAjiZ9E8Ir4oI9lcdr
	 7f9qZXCu9K8admAKApikAsXZ0Q7PoU3W7XM8HDU3bE1M+hmCtetbogMZmxDpgM3+P94w7
	 YC/shzcriKkjuOuSRmDXcD0+ZN7V1WyHtLsIrm1oqaSi1VjYmSxDtNXepPYeI4x9jD89u
	 AFItf6kpSc9VBhyV9DTJXCYT3RSbDH30OQezkHw51IRCJ8ohuVhmN20bMKWxqId8Ci0n2
	 2uW+PtM4kjBdfYHg8kZMNaZsnf2Yn+pGb4pKRJeUx8oaqqHxulDVmUdJg4IFDoaUW6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=0Wb1lscg1oWD5cQ2AhsN+rkhA4A/5cSE8aw54IQUfCI=;
	b=U4wG4KKDO6ZEvdQlitLhf54pXbAKXlnxojbZpa8FfbuMNu1CvwrP+MsCLg0KUzwo0rbq
	 plXKnZjQ2sq4dOlcK2RaW4d+CteHFWx/YDhrlY/heyzsd+TEW44+vywJjiBu6TfntpJsu
	 F/8pyKLkaTjy7NNQxfH1PfsjaTF7rU5vrZAD4CHEh45WjLKcCupdQfNCzz9QInIaHCXaZ
	 /Sqz3oAIgqxX6NvMEG1tj9TaekQsfMUvzn9b4p5raATzIx4rlYzns4lHhNyYUJmZ1GiTB
	 mgkbZ+lS52x3n9Nc5S1UxZlKGhWXVUICi4l/nxxtsILtjtl5zc4DeF/6I+Xum/l7iFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="VNZ/d63Q";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D123A606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 21:48:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D123A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VNZ/d63Q
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b595601695so18865537b3.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 13:48:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797112123; cv=none;
        d=google.com; s=arc-20260327;
        b=VZoc1xHV7exeWgHq1mdcahuQW9H7gKDjPfPc96J5QM20tS/Rq6/KyH53APHckw69w4
         RLnFmTkTu+z1y3/C134TL5ZaLnmzqgDeilNub47LPnfsLDiDRstfg2sVWvil+ShKG8Ks
         2aVFLxBCkOQXOLENIzR3LHTG1aLN3r+2QTjROJUEM+DTznZgbYYwN0QTqnj3fw5Z+66J
         g2XTRBf84WgF/PuTyac4NynS8sHDbCIbkbb2MeMQXk5YsQPkSLGmHOk1j0KfreDH2C+s
         WVd48LR5iEFMEIF3Q+r9fcHq3iwHhrSGoZjvte4NW61tG0WGelTV89kKC4cmon7Ez9x6
         fq9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=0Wb1lscg1oWD5cQ2AhsN+rkhA4A/5cSE8aw54IQUfCI=;
        fh=mpc2gqnCZlxD/UiYeXmfxzVEb9SjzN7Iqqk6zb0JKFs=;
        b=Lx545kyQEhF/lI3PsXFiv3RaxKuyfk8Q9i3WX4IOh6ZK41s4+2bVrLu9zmh1MlKVdO
         CbA9D5fNU7razjZda0GTR0+5PUjR8kzbYj1AtJv4RP9v/NkLGAoPHgNbwx/SzN/BYkiq
         5g5rZ42Z7NYSlXJKZrrSx6gN94oallzy2Tgbpe1Q7jUf6VLjchFrvfWD/jAJsL9X3Bub
         GRHbP0ZoOP6XZuYJzcmCTQO+HIRFPz9Nf6RbcLhmeRquWtu/HMd3uL1WTQMe5Wf72Dyx
         Rv5BKL6pu2t6XEO/L0Nvo6eELpfJU5X7DVcPlepTllhQJrwjb3pGYnIDVFHo6AuRESJj
         m4kA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797112123; x=1797716923; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0Wb1lscg1oWD5cQ2AhsN+rkhA4A/5cSE8aw54IQUfCI=;
        b=VNZ/d63QdLqh/ndLusMhP/r6IWGwR0F/cYkK4dp499wzvh4mz8Tmef/nKG2dflwJ3e
         /dBIg6vw5vCroLjd24BBJmHV9EXbftvHRNBcN3iUIdW75/JxRVRNyeVV0b2kc8u1lx/3
         J9P8uXwfxcU/9mjLbZajP8p23zHCxIzL5eJOgJRfG1fMmdV6G6PCJQdsvrrrRcoRpWjT
         JuTnYHGkKx54no8xM6c15hupUii/Szq7orDuJqMxZ/Tr1Cwn1daxGkJk2wcb/Q9bMKyq
         98bIvzA2gceoFYZutEOmdH5j/HG8MBMLF7Rf9WY7gfDvOg0Tfqoh3Sy9oOONR5nje6dV
         yR8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797112123; x=1797716923;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0Wb1lscg1oWD5cQ2AhsN+rkhA4A/5cSE8aw54IQUfCI=;
        b=EOyBrbUn53EKfauVZsINMFSmy5pNq9L/bbw4rOUNLjfViOeoH3ZOJQyKVdBDGslrhB
         OOKy0jUQpXcG6p17WqSo3B+dQc4HMXRjcU/Dvbp7+VhD7LAmrgsjS/S/394ZdjL3S1aZ
         74giZT8Qc6LY9HmqHgXD9A4eELZ0VVMUuoi10r7R/QCOwEA8+66zVMysYfZppUR+TWEF
         uSUzVpDhguG9CjetukXAtJiTovAvXRXWxoW9cGOprMyqIEX+A2VHGdmMXYVmfCYZXvVp
         P4oq6C1QbO+EWX2kD0qMTQOcnlG1J3YSpkziC/umeCrUGmJWTvaecElEhoAt4yDlxTVg
         04rQ==
X-Forwarded-Encrypted: i=1; AL+hErHy6jOssGiE+XsZsGxJxR7SyhaQiXfGVizUERy6zBdkT9ctrh1V+uCMBpXmZ7DBjiTwoZvhPW6AotRqcMM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcvXVUoHmPBN/+ARDoEqnfdTr0gzRVneUh3dlsM/cTV+x27eNy
	RmDbtiMSbMKmCgVuC8Pm+xvg7ZxcPTgGHLQIng4EhSp5MSVgH2pXvxzJWnm6wNqsGIQXzviLqcH
	tSuR3f4CtLGjE5ziAnWEqmAyBkjlWXHc5Sx7rAuMr
X-Gm-Gg: AZFdTZd7nWRzimhMcPFpzKTfU0DhFqS/iRtiPfQeuf0WeZzZf91jzJYZGgOI9FmuEcJ
	oVQa21auHfT/57WpDr1BLD0dhYC+16h1gMcZ4wz8MfmRbu1hzaMW575H0EhmIFuEWB1/pX5FyB3
	XfH6UnzY87k4j9nwmOq3j876YGSmkY7RDG9o9ZYppRwvUtVPDhQdzfXqGzHL/wZRG7oOoncmBjN
	xunrkRYo85t9ORxr9UleIbMptLVSJLJcOQc2u3xu1SBv8unqevqRNkU6MunWzVkb9u4PNO9p587
	xtaxvAuja//Vrh97i0icZoxUzHy/wn5recjBrfXsLI6cIP79zBKxPmcHX4k2eD8BvSPYoP5+XFv
	AXX0iKVCzh5p7zbb00YYmpozv+GYsW7xMOGxJlN+kP6QPJNtrHVe5LvwLiVARAL6AZQh1Cvw9hP
	fcUO0nLkowDvMM
X-Received: by 2002:a05:690c:9518:b0:8b3:3fcb:2c15 with SMTP id
 00721157ae682-8b777666546mr3107117b3.49.1797112122092; Sat, 12 Dec 2026
 13:48:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205065552.2594113-1-samagazaryan@google.com>
 <20261205065552.2594113-5-samagazaryan@google.com> <axmU8M14-09ijKdH@lizhi-Precision-Tower-5810>
In-Reply-To: <axmU8M14-09ijKdH@lizhi-Precision-Tower-5810>
From: Sam Agazaryan <samagazaryan@google.com>
Date: Sat, 12 Dec 2026 13:48:30 -0800
X-Gm-Features: Aa3M54qdD4kvTA8_LRn3ORrcX0tNicQu93A28t_6RzzT3ppPDWJsqeuAIMPoAD0
Message-ID: <CAHreonHyYD6qSVOwh2OOqbOh=nbiuCmQdOMbvJLK=eVmpNirPw@mail.gmail.com>
Subject: Re: [PATCH v2 4/4] i3c: master: Preserve IBI workqueue across DAA
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>, linux-i3c@lists.infradead.org, 
	Frank Li <Frank.Li@nxp.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	Miquel Raynal <miquel.raynal@bootlin.com>, Jeremy Kerr <jk@codeconstruct.com.au>, 
	Joel Stanley <joel@jms.id.au>, Zbigniew Lukwinski <zbigniew.lukwinski@linux.intel.com>, 
	Ravindra Yashvant Shinde <ravindra.yashvant.shinde@nxp.com>, Bart Van Assche <bvanassche@acm.org>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 09, 2026 at 12:50:40PM -0500, Frank Li wrote:
> I remember you add dev information in ibi. Can you check if (olddev == ibi->dev)
> instead of adding new has_controller_resources?

There is no dev pointer in struct i3c_device_ibi_info. Patch 3 added
ibi and i3cdev pointers to struct i3c_generic_ibi_slot, not to
i3c_device_ibi_info, so there is nothing to compare olddev against.

The flag is for the failure case. Before this series, if the IBI
request for newdev failed after DAA, newdev->ibi stayed NULL, and the
later enable, disable and free returned early on that NULL. With this
patch, newdev->ibi is never NULL there: it holds the IBI info moved
over from olddev, workqueue included. So the code needs another way to
know that the controller has nothing set up for newdev, and that is
what has_controller_resources records.

If you prefer, I can replace the flag with a pointer, say ibi->owner,
set to newdev when the controller request succeeds and to NULL when it
fails or is freed. The checks then become ibi->owner == dev. I went with
the bool so the IBI info never points at olddev, which DAA frees. Either
way works for me.

Sam
