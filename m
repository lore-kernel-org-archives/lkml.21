Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796473026;
	b=cNhWRkY/gzPmYRK7XkfZUMKeRxNyp7YkzdK2z0i0QpF9MfvLa3nv/36zfpyDCEayLQFR
	 CYXtP0SMMHc06eUKW40nd98P430uPGkm4Bk1bXKrgVBbl1LeNiHFJZOCkaR64b1nT82lK
	 qIqebXcY8AAgh5KKq1vKBW+ob2kw0YsIUbrGolflONqMvUqeJgh9IZkwgmIMyhA8F6fn+
	 Bc647cOQjVW+p18UGEmoRHEMa09vGL0YO6fYqzs/zs1hxvcxdvpD6DRNuM4IAT2cvYBSr
	 iYn/tqz6jEj5cm8Idnxz/i+FobftrOcZG/eeIacaIrbub42mMcOijXX9QcTh7iA1MDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796473026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=f1ZXAfybsr8Fiv58faaUpY1fV7nr0IymiTbeLLHYgwk=;
	b=MIZlbCwxWY6+cIQC367QcvvERV+yQeM1Pt6PLgXuI6mXitZhbK8UPsVoUbxNSjOCCf7z
	 3VpFHEdvSR97q/P8C29QyhzF21RPy9/834NAV6RsiRuwDI2i8XUqFQ1i9VhzeO0ogSdDn
	 WFr6HLP8jMAtV1pgrj6BFPfQxsUm3wkOyPS9E7HYRKaifOf3TPkgpfncT2DziiHyb40ws
	 xMQfVE8ICY2K1x6mSUK6ZpOhkNx048Jikm6/tku99Zxi/5bx8AWbbaJr0PgUAqEJBhAcP
	 QN9BX2eqqoWi1gdsmurB7v+eqQ3lb2AsjA34GJUg3vJoYt+p7OGmgN8JSNDtW9CONDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JtRI5697;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC651606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 12:17:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC651606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JtRI5697
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-387486ad5abso2902085eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 04:17:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796473025; x=1797077825; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f1ZXAfybsr8Fiv58faaUpY1fV7nr0IymiTbeLLHYgwk=;
        b=JtRI5697uNtERDsPh75OFSoQVPipipcXgUlihrHHZ8IWP5ry4ISvsbQQkajO0eyMDJ
         vg9LB4zzTtqwvIQHlNwbBqchd4e6IBsPKj216/QrGvtM5K+i5rqRZPH67yRrm6wXGl6c
         vqbSpIrS+gpdupltmkww1NWgrgP5A4nEnD256kA52tdkBPZgLZp0WbHwMl11Or9lZsu/
         s2n5ysLcI5dmafkGliQXCnRrsJao1KHQ6GqMNp7g4bPh1MWk+DyXqglA/d7dMEHzLQjK
         /PywT3aTNGSMLA+diQlAYfrL4Ley0EwQrHTAIhkuIMfZaWSXNk6DTu9pPqAuCwabk2x9
         ltng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796473025; x=1797077825;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f1ZXAfybsr8Fiv58faaUpY1fV7nr0IymiTbeLLHYgwk=;
        b=K7xaz9gQ07Ia+1Cq7w7Uo8v94ESmXIQwyrSP8iaCm8kbPMIcoYamHNtTc2s19TNBZU
         e9yFF/pIkNP5PmrHHnpRX5niqUMoaLlGcTNrl0QEpEXQGEDsR1L7qAe6aeDts4Xv6eiT
         TEAWqsKAzgci5Wjubd/1cmI/tZW/pCYegjUWK0u7iTpbubV4ZEbYlDyUASqAWHUeLJWQ
         1YIYTJy6fFY7vNx3v9SCXZGZuU1+ZjuksIaVNxZNC7xnLGfIuqr5vl/JZ/dQEH/bhWoA
         jJluNh3ncABBJzad7XofIj3gJ+Ms/Chy2mtPdceY38Gk+sH9E3/fDh8RO1oNZ8y3Y/B5
         GZNg==
X-Gm-Message-State: AB4q+uEDk1LR2exJmvr5dPHmetKj7sjg8skfQt2gVs65EoxoNNhLyOpN
	/w99iNq5NSES6lKHtScJOGAg+MM7JvweRCV4EYsR0rKN95arX7fze/5g
X-Gm-Gg: AZFdTZcDjt8SbGI8cnJYOxiFGXwGvMkROTGl9VBXaCPdY9DiIKNcyAvotIC44mb8UxM
	8WZtjw3D0fZ7E5WjMKyYX1i0hnBFybC9h/AZcFVem4pBYHpnFT6PhhOcIACxuhKCg9ta/rq1Ru2
	OuLZDAWfrN1G6eiHs30blFjxFYyzYHfv5Ka/HkvQdEQm1d9oLXCzbaQ+89j8fepq5zMbNE6H0Jq
	jlN3rfhDlK5FCCxEF2X3gqo9/T1Jx23oXgJnbF+2scP/eHXrlXIrcUjxv4NxLed3Z1RZASiEgtU
	t4wr/bOoEwHlu3vh1H9sBY4qeOX6rVX8OL5N4cCVboQrv6eSbtIgumglN5aYmyU+P6fzarw7sbU
	vRGqBXZFcbKe2Fq/IarY/bWE1LFDsmcRzy5+WnYXyPkwAS8BIqyas+ZZDKwcTkLt8isM3fBS/1i
	rmCU89yRXJLVUe0wvYrNM/UOuiTlliXn4TYugswjrjPktTV+0xCpXLwejeb5hiWCqGxqiav5nGf
	fsk3wKSOG39eZNjlnZ4bya/hwctGArQN6BsqtpdKweShk+bDNAceJHURmF0f+GELwPcX/yhACHx
	6OEDNTZ0Qrav3haj/D0iYquVjkEgpogJvDk+HWtZ8DzKopRU8WiXDcVT+ogkqDySBGy6pgxV
X-Received: by 2002:a05:7301:1402:b0:36e:b3e6:ebe7 with SMTP id 5a478bee46e88-387521c9ec2mr5038994eec.26.1796473024917;
        Sat, 05 Dec 2026 04:17:04 -0800 (PST)
Received: from localhost.localdomain ([103.178.204.68])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875226fa94sm17633415eec.29.2026.12.05.04.17.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 04:17:04 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: sreekuttan2156239@gmail.com,
	perex@perex.cz,
	tiwai@suse.de
Cc: linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH] ALSA: hda: Fix PCI connectivity check for parent buses
Date: Sat,  5 Dec 2026 12:16:39 +0000
Message-ID: <20261205121639.2679-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205114349.4074-1-sreekuttan2156239@gmail.com>
References: <20261205114349.4074-1-sreekuttan2156239@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

Thanks for the review. You're right.

Sashiko AI pointed out an issue in my patch. 
The original NULL check order is needed for 
Intel Arrow Lake systems.

Moving the NULL check before the bus comparison 
could break display audio support.

I'll withdraw my patch and keep the original code.

Special thanks to Sashiko AI for catching this issue, and 
thanks to the maintainers and everyone following this patch.

Best regards,
Sreeraj
