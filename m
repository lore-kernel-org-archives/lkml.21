Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639369;
	b=0uunaokk1YebtU23O/IIfFuvl2m5Hgh/VhxHltuxp51vRIiOQJIb2KUuICUvgd+FVryU
	 JscHk8ASyoUtqO6g4s+jN/l/yO99OYUpOfkSW4yVLmv0uLlaxDJg7Grlr69zuBfjzEeS3
	 tBXc3CT4m4fA18jO3uq8L4BWPGYQBfhNBlmrrVWMPz+xu4Zki1On2w9YF0lcRotJrSv7W
	 AsyKLQWF0JBkCzGp30GdixDWDbQE132Cj28feQuG5LR/wNnhLO808sOVnnNY5UE7nIx8B
	 CRrBuBGuO8i29yn9aTQIoVJM+m5xHm/zFOorI4DRVOWHZDhgjhF8daAPTceaIAJTQ6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=q6MqBXbUcC5iFPpkpQFirq7mMtLJDhG9TeK+C5x0r/A=;
	b=t7cgxf64ZMhYE+gbQxDPDs0D25gWYuFsPg6+I32ddsCIM4KxZ4JGhBMdQfx39+csj3F8
	 tqRqg8e2JVuiIyVKm1mnj5J5DjBbOv4wjMuKIJelbUOr+UeLucQAgRHiLen0g36Byf7/e
	 3fP/lxbSIs/Y3B8oMpy6F1PK7vqBdYgobmAiTOuQ/y9spLa1zVoRFbFLoMBwes3pCXauL
	 J3NyYN5lVYjeiERp+lSq1gFjArioap8nmPHS4FIeIjuTA6SEA/5KreIVdJCj6Aoa9aB3N
	 ESHjPvnm+J1hNwdKDxW/2SZxEg/3KIETZNTm1i0V7tIlksYyZtNY0Ux02OqjNo82h2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=TtLg5KYF;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F30F5606A33A
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 10:29:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F30F5606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=TtLg5KYF
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c52640e8b95so398978866b.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 02:29:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796639367; x=1797244167; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q6MqBXbUcC5iFPpkpQFirq7mMtLJDhG9TeK+C5x0r/A=;
        b=TtLg5KYFaHS0VyCSIMOfH15SEn4uhZUllnZR1dCnH9dF4pIKJhmhkWmv/Qvxuq+0wC
         YYT8xo1oNHUB2kyJ3BbYUtx/hlYqONj8CBYnJ5sgf5+P1Bwa6EbMvdkclI0hrjW2F+J9
         jTD3JwG15/aDmk9vXtoJ5pTnjVLHAsXmxiZtU0Ln0HONDNxmbR8pXY0B5BqeFig2wKQV
         q1Us+xnPHup9zzf3cIjEDS1foAvLysO0d485v+wCYvqrpzDQ1l1av88Ivu8F16EODFq/
         Ubq6ulasJTVEkL+Bmuq7BnJ2pVeTwkW9iw6TpLQ71cjOGAutoE5XSyRK+PvBpl5iefbC
         Xg3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639367; x=1797244167;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q6MqBXbUcC5iFPpkpQFirq7mMtLJDhG9TeK+C5x0r/A=;
        b=czlyBQnwbe+L0/AajlLQNepVIcF1dyUmY+6FoWAOksKQLWu4DASDfC2wzZ+D2II3QK
         EMfAjhtWx8FDNrCqpCstouIFxgLFfotrhkiyLecltqUhzAoPAo6u+1hd7aOe5x2YGtjK
         5qefemWiJNjSgHb41vYMOY8vqZ7sb15ceaOEObkmVej7JGcNIaJqNvsp+IDuFJ7/QvZG
         adl9hkZkRn3ELNLT3ItWy4OHE8lsT2gUWbsp1JvW/5bvpiSwB2Wioq24YXjZ9fMJLOhr
         FloSphQKl/F3Wl3HZe26AAY1pkK6BHh0bLCVqm2qccfy9MhYxP01h/8xrU6WzU6cpELX
         p83Q==
X-Forwarded-Encrypted: i=1; AL+hErHQ55gJNI+XDXeTNHU046gAky9mGt1NMWwf1GHVcDxDG4FC2xq3YOO3PBka2KpiPiYHOmam0IBkgzaEz2g=@vger.kernel.org
X-Gm-Message-State: APuU4Z8XNmJqJln+5hd5kOjeqsb+PqKoZKFDGfPHg2v18GraahXv39ay
	w+zwB0lMbAAOSJfNc9pRN21STItmYqbkan07pUiPOCYrG5L8TIG+6b6HYXnviATuYg==
X-Gm-Gg: AZFdTZcCpmexJAjJnKq8iqjR7GYKNE/pW/jI0uDHWw52HRSWHVY3fIRJ58hGm9AMQQS
	m4+KKw3TFnNRiga1QtpNNZBbw0ieucVxa+X9JDnAifOJz7aYpd8CWYyb63mS3M7bMbT1zCQsEkp
	5s8XioZSFLnYQN2Hqi5xZr7mlzmOJQmmHnGCNRr3d5Tr9GZKDf9Zsif1QIOSK7DN048HTEet/9y
	L0DyxGxNwMFu8vY8v60AarXVkrg48xX2w3PNxS46iH+OBdIZgISWQiKVfz+k+Xk0/ZGL5owOaE9
	th88MAujw/yE4vdHQ0lNyKNr1vsczv8c1z89IkAsb39T2qQD4TnZsgdxbcUj+/gtZKs7VNoRo11
	J7NcL/KypTBIo4N6LD6PfOg6PuuXwuNf/APVnndCze51FH2XvSqlVS8BnkmNmKhyTuRpXhPF8IN
	GSBUJQQ/L3tTlwO47E0/3GGwWzQgcgXcLnjlYhXWqwncna4RL2mJ4osI1EvZ+qEbN62POQbG3Rw
	QWon9rf042HVHeZkdXGjSQgNWWeu+qaZlw0uH/CgM534pJfOyQ7/IUYa1unVehhT0vWownyFb81
	ECdgI23iYJBMTVapmcJ5eBORmf5Xrrahq8E+f2/avLQ5pcxwJrrBUPruwVqNo+xiqTPg1l6b/td
	EiLZ01RzkF6HCbBukDIoj4Sr2hNSB4NjY55qkUbMvm0tCn+T1yfH9uOkvHSVD8jPu+l6uDnJQpU
	DfHLPx08CWuYC8jQx0NGfa4iJu0bHiIBaUGQG3ejvd4EW+4k8N0LnbXzsd2Dq1hkJCQt6pF/8Mj
	RweJOS5eHekTt0LxMhjlnHo4HgNuBmyfjvABvcaXbLT8b2i1OLfyguseXAR1CFaykbD52/roA68
	dgNbc03z2Cs=
X-Received: by 2002:a17:907:2da5:b0:c52:76ec:9dde with SMTP id a640c23a62f3a-c5276ec9e81mr529600866b.34.1796639367258;
        Mon, 07 Dec 2026 02:29:27 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.220.22])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525afa332csm408867166b.0.2026.12.07.02.29.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:29:26 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: olteanv@gmail.com
Cc: andrew@lunn.ch,
	netdev@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	alvin.sipraga@analog.com,
	sdf.kernel@gmail.com,
	linusw@kernel.org,
	florian.fainelli@broadcom.com,
	f.fainelli@gmail.com,
	paweldembicki@gmail.com,
	tobias@waldekranz.com,
	daniel@makrotopia.org,
	linux@armlinux.org.uk,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2 0/7] net: dsa: bridge numbers across switches
Date: Mon,  7 Dec 2026 11:29:27 +0100
Message-ID: <20261207102927.3755632-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axZ3u564gg6VdjZN@skbuf>
References: <20261206100504.1409651-1-julius@bairaktaris.de> <axWZAlNxFFH4Vko6@skbuf> <20261206230910.647001-1-julius@bairaktaris.de> <axZ3u564gg6VdjZN@skbuf>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

On Mon, Dec 07, 2026 at 11:53:49AM +0200, Vladimir Oltean wrote:
> There are a gazillion problems in this world, but as a general rule of
> thumb, if it's an LLM that pointed you to them rather than they having
> real world impact, direct all such patches to net-next. dsa_loop is not
> a real world driver and may also be used non-real-world conditions.

Understood. None of these was hit on real hardware, so I am withdrawing
v2 from net. What the qca8k tag_8021q work needs will come to net-next.

> Also, the stable kernel (to which 'net' patches will be backported) is
> supposed to be stable, so changing the locking scheme of a framework is
> a major decision and the justification must be strong as well. Please
> consider updating Documentation/networking/dsa/dsa.rst with the locking
> rules you want to propose, explain why they're this way, and please
> hand-type that part.

I am dropping 7/7. If I come back to it, it will carry the dsa.rst
change, written by me.

pw-bot: cr

Julius
