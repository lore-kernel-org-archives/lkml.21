Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786162;
	b=k/BNFFx56PeCxziHIjKnTc87b0amJqyLZKZqo6RYWNMQgxiSCnWXWREErd0qveakkqug
	 5Gn9ItXpTFEiVNlj49QkMFUmXLuzzluKH4B9D++3ronzorNHpuA78Tdqd0FfHasTcVMFX
	 PFrfmdfB3e0Dn5qM2hFGxoL07JODNU2BLtI3bYVWNdrcgPhpVNbTo/jEa7BwypnXMvn9m
	 mm8AZTsa4uNRTo5BoyY9gRN946KywEZ4Bdhll5rmcOl06tJe4xuZJrcJXjdRPh8w5Ekhj
	 wMzoWK4wAISG50Yy/FGrbaJ6QU4nEgbQNJ0k6jLdp0s0ezz5SL6ZZtKcB8brLXHsPpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=nOMEM9Rn7XnurLwMFjf0rOO7uMEo6o2ZZBwAlAyKRII=;
	b=KG3MdVCOJZWs8YTNExJvsOIQCIdNSSxyDMjfipHyfq82MpCiEVYKuywSSWUjWVBwA5nA
	 ld5zC0i7RX35Mz0hlHPlotQXRUdHF0SWz0zotejxdI4zvbRThLWO3fzORUEW+TArX0yW5
	 ug9Zs2Kcqj4Or0hL7Xzu+fgcrDC8Ffy9bTwjPSRQ1DOrVl6C4B/XRSpzZAPSXc3Mn7ol9
	 3LF41eZmHadU/ajkSUstAwdG0WprUMr+DPD4+jO6eKL9s6VeF1/xJmHB0BZWG0U+nAsSm
	 LBVar6bWq5XkWyjJEYSPvDtrFCKJDISqOdcfKhwYb72R7THnxRCaudimkF7LJ9sCQLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J0lNo4zz;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED0A1606A320
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 03:16:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED0A1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J0lNo4zz
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3282db206d3so1043231eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 19:16:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796786161; x=1797390961; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nOMEM9Rn7XnurLwMFjf0rOO7uMEo6o2ZZBwAlAyKRII=;
        b=J0lNo4zzDkM07L/bioTLflBhRlXlrd1mw8fzJtIXHvuEnAFk71fkbvv3IkRZWrhmPE
         b8oOHHsD4uuXgFJyzLX5a96/+S9PXmKpOtveRjGxAPqKpiafsQpFHA8T4BHzNwB6qUxK
         gdhZZEPpAT86OeAYnzGyG0JWhwJsi7jrDcqUTxpVSx4o0XnZ0bcnIBtspkwJbGyBXXvt
         0DD9PGt4n+3r6lRuq7wIJCnABXvUT26Xw3maynqTXUdc95wqGEq0H60rcit7DiKoNYuI
         z5ME5TkTEEhlnfBBkDeM+qS7XfPr0y0KBLP0RsKLcAYlcdwcv+y/s42uIPd3H4Cro9s0
         OK0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796786161; x=1797390961;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nOMEM9Rn7XnurLwMFjf0rOO7uMEo6o2ZZBwAlAyKRII=;
        b=1axksSpqHIxmFxiDo6N8lErWoaKJuErnWyrDBFB3toOdxi698uHt80mZ+4iGHL1toX
         9knFzl+0PalMBtT3j93km1ux18SCN6szdrfTtMyY/FSaoSY2t5NLFzkD6vHPEmPLQLfz
         4zDcBe4KrR7++lScxDBpP5AeVrECDxhCRFKUO+LIr1nUduIWUK4Hx077fEIbXFtXHRaW
         fSNZs6ImvfsNn7XWQhwAvRZRLmPeC4gGwGj4ILVgPozCWgT1Yn9r09Fj7asFF5MzFzj+
         3gttWYW1mwXYrjlD7Gs2cLE5GPP0kO+iwij3MjiaIKOdmyIhZEWBsH9YHeIi94aWksqR
         u8Ow==
X-Forwarded-Encrypted: i=1; AL+hErHcNa20b7aWFWWIwRsg89KnpHsK+mIcucc95a1IzuPLCRLFgYa7qw96yAweLrLge8zwSf4+uFh2pJHi/Q4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEutlTPJJ3WeDK235Ey95xeVQC53bgzSXxwqCM0+mVokZlmkq9c
	A09+Z176RNWplDQsPzlZBgqfdNI1mJqjo2S77IlJrAQp95mLwHkge13b
X-Gm-Gg: AZFdTZd0Nvl+AhZekoKzpdIpADRqtXSSMWYBIGPuLJ9FhKOBrAI7CwCZtjTu60qDl4a
	ubYb/FlV4Wl12bok9KIMJwpv6HNsHAJq5ngF72cJ3nvPpCqp7syd8XLSe1D/nKq/aGX2kRlCtDO
	6lb0+8GuROP/Ua86QhbzWdlXnpaewUh0AQVAJ7A9kHkflJc2iFHNBfTwhbdGoLjaLqHXDCSe/jG
	IoeDTlyq/FZUTJ04D4rxqNi1ODjk38X7zmLFVWRQE6BBUg35CUHibjEMKSoI+uQTL75Aouefe+I
	X7oecKdgYn1bSw6DJYz9u06CT4vs0dZ4d/9kKVmklMZEqdWnndbYrmmU+J/EWr6c3hKN2COOwZG
	0seScFNBkq6e5kmPp5Mn7ULr0MuonW8O+Q/2nAlklG+oLXjWciKrbeqSaW/q47Am2TKLJr4nIct
	HaLswe72F+JPVt8vTgtAehBHQrsz9zX2FZYDUpQTiFwScNuiS3HFUtE4FMgbhII6ikBJ1L6uzV1
	LXaTCAVOFSMI7EMdo1AXwAmg97cremP/fq7jf5nRklZyK0iPNto7sYsTAyPBvR2snxt/Mc8AHEQ
	9Qad6D0XejmGY+baLmkhdCoDGaDsSRJvyJrcm1wfIzjz9X1b9jlr7Nbw3RbwNO7yLkTbEbAN+r8
	YUr0VHNMjAXBH7RxP69vbhlrOGcWyKdW9NkoIDICqY4Ckfw==
X-Received: by 2002:a05:693c:8814:10b0:386:b4a1:d92a with SMTP id 5a478bee46e88-389bc2083b0mr1431906eec.1.1796786160677;
        Tue, 08 Dec 2026 19:16:00 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef9b84bsm2533591eec.19.2026.12.08.19.15.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:16:00 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Nas Chung <nas.chung@chipsnmedia.com>,
 Nicolas Dufresne <nicolas.dufresne@collabora.com>
Cc: Jackson Lee <jackson.lee@chipsnmedia.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Hans Verkuil <hverkuil+cisco@kernel.org>, linux-media@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: chips-media: wave5: protect instances insertion
 with irq locks
Date: Wed, 09 Dec 2026 11:15:56 +0800
Message-ID: <179678615615.1325423.7156680579513941660@gmail.com>
In-Reply-To: <94cf3d01cc17fa0f1c2012ea50bd0d4248a5b972.camel@collabora.com>
References: <20261207070100.2593211-1-shunsheng1218@gmail.com> =?utf-8?q?=3C?=
 =?utf-8?q?SL2P216MB2441D120AE8613E385B88266FB562=40SL2P216MB2441=2EKORP216?=
 =?utf-8?q?=2EPROD=2EOUTLOOK=2ECOM=3E?=
 <94cf3d01cc17fa0f1c2012ea50bd0d4248a5b972.camel@collabora.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Nas, Nicolas,

Thank you Nas for reproducing the hang and testing this fix on TI J721S2
(Wave521C) hardware, and thank you Nicolas for the clarification on the
Assisted-by tag.

I've just sent v2 with the flags declarations moved to the end of both
open functions, Nas's Tested-by tag included, and the AI-assistance note
kept below the '---' separator:

  https://lore.kernel.org/all/20261209031428.1322797-1-shunsheng1218@gmail.co=
m/

Best regards,
Yaohan

