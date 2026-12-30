Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798593181;
	b=ymNs25czurJBldtdiFchSjqiEIDy5TR0Q6Ab8VY9ruHJ/XlZdKgidVmvEMRwioHezwXH
	 nsprjOglykZHkNTz39tkWAB+oWu91MsjE+Em3grIMRtjeXThVFhyIAO5FaQOFmiKPiFOA
	 tOtsAJCXHykYzpY9HsUNK6wSw/c/hslSnfx80YpRliGIgOsAVZNnmG/Kd+EqNQmqkss76
	 6UK3tafXTY804C7QHi6O1yO69e7Rxpstwohig9300ZIOxRNTjZRorywd0TTGNGSY3semF
	 1w22Q3ICTxy1KSRnJPso55ptfy/zYKWQDXO+f6yHfSnOgpVTh4Zto6+bfERoqfE7Qog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798593181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=ejcL20qYNCO4bNsNONJcO9+LQHSFgZat2vwag7219Pc=;
	b=0oTDWThoy1JAudUTbUyoPg7UGkuWJo7x7lieXrZnZJJpqYE5LySUPkBi7gs3k4ficzB7
	 8brAWqjrp+4zgzLkmfpcsB0XcVGJNxzKWzxye4gYtNwyEXQQ6rzOT0P/CjOJTcNuHyDUA
	 uvT9JymJhUyKnn5HtY6AIpCWtua9V/mbNf+rvL/z6bwQPqVlqsu7yyRaqxToZH1J1oSpz
	 aY1XJzYWpQaLo3A7LPqRBLoR5k+WrtokoqSBivtaHFDekhA6pNbfm75qlJCycjIXdiHyE
	 8CUqUCXOrNPZtT/K/38ZFNO03QjuuuMTLAyhMFcKtQRau6gTDY69gyQNQmYvhtr3/nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=P8Z4sOuH;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3D0B606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:12:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3D0B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=P8Z4sOuH
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5a4df40fd7so361046566b.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 17:12:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1798593178; x=1799197978; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ejcL20qYNCO4bNsNONJcO9+LQHSFgZat2vwag7219Pc=;
        b=P8Z4sOuHXXdC55X4JAdWk+VRV6wH9REGa4j5NyQYozwoLRX+6CKXRmVpGJmR7AbRIk
         KYxNPmb6VM1IahWWI2uZii5TSLA9mk9KjyXHKKA/EFOhgfIg3K16USJs1RPewIwpy/pZ
         ZVNws5FRz+pyIxmx1tQ8w2UTVCWb3XST8REwU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798593178; x=1799197978;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ejcL20qYNCO4bNsNONJcO9+LQHSFgZat2vwag7219Pc=;
        b=Yc60TJeiAIFbVOyovsfD/kEWYP2C+Zk0CvpIKdyHeaKhS65WuyNhlfxcWyaGG2gohW
         lCoxbSQYFGZUiv+W5a/ZBO1b1jRuzdRDFc+3IbZQEYKi31kpWM5gjb4pAnKxFFPXpYnl
         8OqlhN3+imFPgHPBB93IZsweIeuwUFE7JdTwEwbSinGOWCGUdHGOV0vN6aeqsLSNMkjN
         RdwzuQ3rgjyW1INZ1UVNC1E+VNJ6ouvhJ4ThtphrH8QqsbLuu3a23rX+/Pr8Ywzjmkph
         EmuRjQ092USncEmmpE5jlrFK4OJRAf2Br2NOgqmcUkgrnF8C8tNc3p/yIaBpQdepqLJV
         Aezw==
X-Gm-Message-State: AB4q+uF9YxogbIGFFyMnyLy2bDzyoI1O55/XnB42Gwz62JihFxuKRCqx
	qpkI4sTh7VHd9NpRcutPV6A7kbdLr1scEcialD1WnIkJxwpo3HuIrNuaoRDRdFjZRtfVntu9otj
	gBm7jy2U=
X-Gm-Gg: AZFdTZdXAuFrTJFO2CDK5GOkklHrF29Ag2O3MhHBnba1kBgtxblqJ6ECJ6K1V4RkzVt
	c5F1xqkfXh0h/o5pwuuZebgtTSPi7tMg3UBDFeJMnlmprTv1G3LBqpGD1dkQRmC/GI/yZ9nP//N
	2o+6zmreAtAjXfd+7Un+JGb0tqVOykL8madAfPEKLYGOwONlrme8zzYuMb9I0u4uFZVURGy3eOK
	czbLCJaLC8f+JoyW34PZgcNgRiGKtwfi2zmSMbwnFcqosik6iNuov3XieHE1/OstUs3LPcZdIW7
	3JpYFypkQBDthceDt+d2DhrPQ0R4O1gAQ0akK7b7twDb22BjvU93X5rzI8iZ9Ar2eW+HC8y7GF8
	9NOXBOmQXYyQiXhgau9lrDGd2UvbCFIEmBFl0wig4dxwVgfAOEMF1k9qNeDJQJAwIr3fv5GlZ1j
	kXNeFYUhxaW/PaDPF+RQK4e8NOZQkXbSG3E3/7Sbo2LsGI1dvYHTEdP3sq1B3q2QSHEiOzaDF9F
	nv8YsFQd0p8vKWPxSoAyX9XHrMl7zBDOt+qfH46g7zcOi0kb6+0YQkgk4ojhfkn5tOL08QP+V0k
	Be39EqWAHSHb8InPqtE1eHsPRH331JInEzMFLYrvREQI5Pw9XMPiVZ22rBZYo7uSSZVtfwxpSZ6
	Vyxr4BQnUc9CJk4xwvOpwT8U/
X-Received: by 2002:a17:907:3d8b:b0:c4c:b545:f29d with SMTP id a640c23a62f3a-c59ea82a2c0mr1473345766b.36.1798593178256;
        Tue, 29 Dec 2026 17:12:58 -0800 (PST)
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com. [209.85.218.48])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca848sm905091066b.18.2026.12.29.17.12.57
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 17:12:58 -0800 (PST)
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5a4df40fd7so361044866b.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 17:12:57 -0800 (PST)
X-Received: by 2002:a17:906:4fc7:b0:c55:66c3:72 with SMTP id
 a640c23a62f3a-c59ea801db1mr1580038966b.11.1798593177575; Tue, 29 Dec 2026
 17:12:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <azOCM0QFScSQPCC6@parshuram>
In-Reply-To: <azOCM0QFScSQPCC6@parshuram>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Tue, 29 Dec 2026 17:12:41 -0800
X-Gmail-Original-Message-ID: <CAHk-=wgiK05gPZBURxCoJ9caGETZHB7fb12Le35vSgN35vDz_A@mail.gmail.com>
X-Gm-Features: Aa3M54rgpQJQymfiYAxrjdo-i3pGKHQ8_z3bbgtsFJ6MYkThaw-vQlI3dxbDzao
Message-ID: <CAHk-=wgiK05gPZBURxCoJ9caGETZHB7fb12Le35vSgN35vDz_A@mail.gmail.com>
Subject: Re: [GIT PULL]: dmaengine subsystem updates for v7.5
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Tue, 29 Dec 2026 at 01:49, Vinod Koul <vkoul@kernel.org> wrote:
>
> Frank Li (14):
>       async_tx: Mark as Deprecated in Kconfig

This one is completely bogus and I'm dropping it.

Adding that (DEPRECATED) message does absolutely the opposite of what
you actually want it to do: now it starts *asking* people about this
config option, because suddenly this config option has a message.

So that's just garbage. Don't do things like this. That config option
isn't what should get a message, anybody selecting it is what is
broken.

            Linus
