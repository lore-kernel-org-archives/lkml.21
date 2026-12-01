Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129546;
	b=mZKrpIfcABXMA/skgQjEzr0EN8GJbN523Y2meRVLwf2Rbx1g30/EHZeXsUBSKJKfsn7U
	 yuCF2e9DmueH6duyMy/0xv1pzDx2+uP0LaBUyR+itZ/80ablm5w7yBXnXA9ksustd+mjz
	 S5lJSPrjbGWUlflfJPjEnDDhOihPJBQzWXPg/Ndv5zeF9Ro561L5VDkJuLqVf+HHMbq0n
	 o3vmWZNs92ReMjFW9kl8LqlT6DQO+V92i2G2c0UvWDoOH1BdHKJDdoPSFqHgbrF4UJwBK
	 r1DGQNb2W+F2J2x5jw+PsAHguyl67kB+S5TOIkCDIHA7c+P789cBx14KK6g2d8OQQBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
	b=zFIECuxOcKxhK27Xljrwtyd8khOhXmWx0jA673dl2dVWjGimuYDB7sGonInqJ6fOelWs
	 6YL9+S66M5bZfpwLJAXLqTYJvVW1O9DatGWbVvQu/p5TmNaO/BWVyKfQxaipZRg06SKHD
	 oTu3hv/XV5fLiL85NhXaWJSj0jxOyuoCgoECcGDQnI0qUF/3E459lETrDDn2p1q18ViZB
	 6kfYKE5fPACEgEEWbsVUlRHgmfYoAx3z/l+gdoKXAnYb5Z7dpUEYz5epBWrMElXjni0Ib
	 2aEWNzuZjrbP97v867K450G7XyAHg/00cfApWSRgq37JbRmA1tsstmUXry561JYaMdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eMdOfwcv;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62740606A327
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 12:52:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62740606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eMdOfwcv
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-14394530ec6so7190261c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 04:52:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796129545; x=1796734345; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=eMdOfwcve7f0kAJeNayc8Vo48GagllkO0Rx5hfez8FZhJIDzDKMa7bf+fVhVhkVDcL
         xxklJLMA2TuugJPltbHxWC4S78qckT37YOpPkBCJcw7ddgHlxkN8VAobVNDcHyu3jmxo
         G4BTb55VbGotr1J9mqG+b7lMeAMjfqwPaHL7WsKmn8y59IsExJB5dqRdb37/2yBGZAQv
         gjXcS2BWJ2fvekkraLZ9OquqZvy/3MypBSDyvAeZzrvK94pYcyRY/jkuiNqPuoMw6rLc
         cLrQ/vYaMRweUGibwrvscPBbirU/UGxmmqW/eplYfZ3584DvWxite+avFe5RFxTbSEpY
         RzwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129545; x=1796734345;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=vrxp5mFYtf/qAe5mYuGgAICTrF2TrBOvNGJ2NdP3js96MK/u0oSYst0lZpVqDHTkYP
         p5SKXmFy0GHNQ2hauN8QcHHCl9+bBywuQzLgPoslYjFftftQi67nOw27BEIDWqIfe7Hj
         bOa7U03L5jPIJYYndR2BwP9AXZ/CQaZgXCUnVu7fJ5/82Y/jcu3mIMB/f/49gwrHWqGO
         ji/REHMhvRKEZbgLguk980y/9eAFH8RGI70GX3Dnxb3/7fVrcNN0oBQ6I84qSuGX4AC7
         FFTDkSnDs2qdYIZ8Uj1LzfSOr0OTQns6t6RGNtFzz7SL6zhZjLTijpqE/xC3rUOW43YA
         7WnQ==
X-Gm-Message-State: APuU4Z8/Pd6XbSRIJ4rypvuM+5YkiK0+65pYV1leKavbygt3ceN2rah7
	URRlTqsaEr+/0nc6Y5jGUCQXjAt5N2LJG3DeGT+hOad5KRtkmT0NXFwn2YIiVg==
X-Gm-Gg: AZFdTZeqB5c4L55LjQlg4e7svZmx0kg9nbQ3AvUsisZiCBG6RxHgT6CMtbFCR9n8b1B
	Ye3JylGVB/WZ7oZl6Y/iwg6cNPQQGILW0EdEyJs3szHHwUDfd9XcOZm76qKBTfXfozvIckXNGtR
	3/Go75LhQJktNtcfiY4jdOh9cUyo+itOpnRl+F8fnNmLA2ctxd7jam1E3at2+9xOtuGLsws0Umb
	Sf0JruQf3LZe9txbPs6/mLe6iEu4oSRUtrtkUL4hjLo82Tpl+ecOCUqEKBwtvsSH2AJqOyyJYN2
	RF9hw5YqYgynHH/gQgpOG/f1kw49lfc+5qUBZukpWT05PcU+pUC+ITE3zscHLEZu1+IC4Q2u77c
	RR4eV9j7FEt4CyemPOHonbJ/Ina3t588cmZRLSKorTY6RTioiXi7cuD9KvMAmYgPX84eY+epekm
	8IIs9xkP5LXpq3OFusjfeCME8VwJrURVn/M8Hu/P/Om9Fe1/gNElcEAxtoe3esbrgM/Cong6Kat
	V+DtSUaAKKNSmPJ8dSgTGIg49RrWhGDsQPyUYJG7GrGFBNID/DK5PC5haluBM3MfdaFZ6V35bXt
	zXX8tlstgieu5Fk3Nzsv3ti5y4xEUN3EkNrlaQwtJ0E2KNrv61OA
X-Received: by 2002:a05:701a:cccb:10b0:179:a1d0:be39 with SMTP id a92af1059eb24-1b56b709cfbmr28783852c88.29.1796129545420;
        Tue, 01 Dec 2026 04:52:25 -0800 (PST)
Received: from localhost.localdomain ([103.177.252.234])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556847fdasm95184784c88.13.2026.12.01.04.52.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:52:24 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: tiwai@suse.de
Cc: linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	perex@perex.cz,
	sreekuttan2156239@gmail.com
Subject: Re: [PATCH] ALSA: vmaster: Retry follower initialization on failure
Date: Tue,  1 Dec 2026 12:51:49 +0000
Message-ID: <20261201125149.3193-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <87y0a9zax9.wl-tiwai@suse.de>
References: <87y0a9zax9.wl-tiwai@suse.de>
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

Thanks for applying the patch!

Best regards,
Sreeraj
