Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998691;
	b=HUFnV6ZDNnGpN2SzN+3SrHajPjs0IXNMYj4GlJKGjfHGGEuyEPw4cJgbQgeXFZn9O8qV
	 nzexVCbGEEd00MMwXxvif0rRm74y7wcnvRiwxDlnrMGhl9CCJoSxvnuK1JB7uJsovinJ1
	 AjidBxX9y8leffAswOPow6sKslfG76b59NvSv00SCwtexm4mWn4YpplJ9BhFFZOArY7MP
	 iA4zGkccL8xUIhBinKIB6zNUbWtUs7KUbZJYni3AztDlDPhyNkHzEQOfSfbT6Jb8odKAh
	 +tkHwW9lX6F1y1nbaaSH+MqLG/wBrNrQbFD3CCR+ZJAlwl4/fBYSqQh7pVNRtkDYYvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998691;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=xLfDN2RsgLMU8MIzK2zJjOkNwmHRVUTb//1qdewP6gg=;
	b=eTJ6x6dtYS2RF9m9WrVKa1C5ibhu+yqkTZy7aJddq4M03a5rWTiyHHEtlLKE5uN5xa63
	 V08NCxb//yTJW7y9upy/STBEacweAMYUOaZ6B+JUxoZj4xEyl4Cdk2DTEd1qls9asIpSn
	 hy6wGilezLR/Ix1w0PMcbUkgn8pmYrZ+yC0z9uL7auCQO7Q5n7agVkMekuY53vjbs7ogS
	 63QQ6OH/tQ2vrGWYXE0W2XlzneuGtdA1smPBp9vz30oox813DDlKwMKVlXybR+Dctfd4c
	 oMzoqvNMMYvSJCODHfsc99+6F5R8xfvDZRRsNbxDCK6HFysLkfJJzN0zN22sgdbg+xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=f77QWS7F;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C953606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:04:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C953606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=f77QWS7F
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1c00498b961so2391890c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:04:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797998689; x=1798603489; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xLfDN2RsgLMU8MIzK2zJjOkNwmHRVUTb//1qdewP6gg=;
        b=f77QWS7FtO84bAFre7tzqL8mZ26tIihVl+OLBrO4Q9X7v6fjyh8Sa5KpjpQbkXnSrY
         sI5x0FptVkI7I4bp9NH+jsO5GV8F5Xb3isEEnM7qChz6bt32kSbscKWh3tkaXHE+RFrB
         24JSYK1ady9qhHOT/eTBs4LyuGVWvH72x+XcEw8hWHjGembjqGammo8nuBFZ4LiSfGiZ
         EDQhL6BynZneImtQpgnIb18kHL28C5jumEqhV9w9JyxswbBrm9gDaTyS+SxMrwL/Hr4X
         g0hzI3jDnYGg+5h2ZPEXtDmCEdNUOY1ydlrmS/LZRmoqVWVWeu1RZ+4aJkvP4UI91lTR
         2A9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998689; x=1798603489;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xLfDN2RsgLMU8MIzK2zJjOkNwmHRVUTb//1qdewP6gg=;
        b=fDiwfZI7Fu5v9GGrDBcM0X3ITTaw0KWEvCNquqXuwtHHS75VdFqvvI+70Vp1OrcQ4B
         fJbLN5s6YXGoJITzq77cU2Fpg6VwTj8bUCdPFizg+iEyJyMSdOjnPdkxkxBVaRd+XW/s
         uojtO1XtnhvFv1sKA8Rg55JUj5aOK7fSsLfDxSn/EgGVdNUHj5iKlZNBbTldJKzn7Ui8
         c5LISM7nZ6bFjV7iiiYP4x2VBE55TJllTmlT3GCBrakb2+3vQ5p15aAe8r7dukD21WXM
         4eIyJJlqtLTYeW5kEtkKP/OE+3iFx6SHmIZzI4DEAv9QRxHQS4VTG4ckDNSgyuLX/ZVa
         kp+Q==
X-Forwarded-Encrypted: i=1; AL+hErEISx0Npvd7e5xx7+B2Tj/TSaEMqy21Cf+2T/2oyO5VRa1TWp1mcafAPnT78nKcw6rmsx4Fu5QFlQ7fl/c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBAD32xz+9y6GtuaYMYTqIlnpbggaHQpHJAYFX7Qam+VhO+2Xf
	v3I7/P3zdIq6VBVr/wZdS3ABXGc3/CvIhcHogRiT8LSnQi/L+sUjiFGuMldU6CW9h+Y=
X-Gm-Gg: AZFdTZcoGnO7EYTRaXPx7qoV56nu7a5t4avZDPJgdkf/nOvkKGQ82s9xRdGbp2owbAT
	UgOcHHYHwa3tU3Qs2Apgi5sISgmi5qpoCBI9bOeGa+jW2nypdOenJhapc0wydtfB1bU9yVi2YxB
	yBVlvEfeudipZfNl1PVITbYS0RzvHdWxQ9cgejV9Ocx5ndnV0lJ+5cnE+Kjhh6twg9niwl5Rpiw
	shPLlYZlqEWQvH9fFoYjFUQI7xMiKZuMnhNsc7i++UY2eb/nfmKcjpbxT7u+wCVC6iotraQ1bXe
	nAF4H2p/bbO8nePpF+9e7JAgCqoHScSOTNNSaCxSpxh9BC7X1+O5mUVnad6J3alACaxtJvyNN+U
	QoOP0JgzJMw4pxunlhFWA3Qu7uw+5lVOv9eUhV5xE6vhvGJY1iVLy9UZ0uCoNRGXegH2j3WVx0I
	f46T/2mZDeXWW/WJb1PHB8rfeATPXZhPguTP5QsEUwD3A1ahH9hLxbx4BohGTgNdkpItxD8Vaqd
	V2mGw+yMG0OMPMUFOd/wYcPNhh0lSQtY0I9g4VKSw+Gy4dyQ1wNCqd9cCxI1s2zZS8apApgPWad
	xfe9VXIgRVIQl+2mNNr3VtKoIBMRJRwuppOYZX/WDB6jPjyIFb88qqKkgv1C2//OZESC9ogB810
	i+Loir2e2kXVHySvvRx0x8kDwfZvHf6MvW4BHxCQw3T5P3pqspz+Q8N20pa46xcyyaDm2I6q7
X-Received: by 2002:a05:7022:28b:10b0:1c3:4d6e:9718 with SMTP id a92af1059eb24-1c9adab888bmr4351819c88.0.1797998689449;
        Tue, 22 Dec 2026 20:04:49 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm36735063c88.15.2026.12.22.20.04.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:04:49 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: yukuai@fygo.io, Haoli Zhang <26031212468@stu.xidian.edu.cn>
Cc: linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
 bvanassche@acm.org, lucmiccio@gmail.com, paolo.valente@linaro.org, 
 syzbot+1aa50774379f0420d8f9@syzkaller.appspotmail.com, 
 25031212117@stu.xidian.edu.cn, byu@xidian.edu.cn
In-Reply-To: <20261220094326.940983-1-26031212468@stu.xidian.edu.cn>
References: <20261220094326.940983-1-26031212468@stu.xidian.edu.cn>
Subject: Re: [PATCH v4] block, bfq: serialize debug stats with scheduler
 lock
Message-Id: <179799868858.30870.6855462026796238306.b4-ty@b4>
Date: Tue, 22 Dec 2026 21:04:48 -0700
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Sun, 20 Dec 2026 17:43:26 +0800, Haoli Zhang wrote:
> bfq_insert_request() updates debug statistics after dropping bfqd->lock.
> The request may be dispatched and completed, and bfqq may be freed or moved
> before bfq_update_insert_stats() dereferences it. q->queue_lock does not
> serialize all BFQ state read by the helper: bfqq->entity.parent,
> bfqd->in_service_queue, and the group's state flags are protected by
> bfqd->lock.
> 
> [...]

Applied to block-7.5, thanks!

[1/1] block, bfq: serialize debug stats with scheduler lock
      commit: d4f50f42025e42f90c30cae8bbe92d3645335807

Best regards,
-- 
Jens Axboe



