Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405280;
	b=G3eRduYKqigu3h+IPWviKFdQrM4+ah1K+QPkRxnCL4dInkJblzd9eUocfozovoq6qwBX
	 ue56swOX9fWJD/vBE4MoIFv8OaVhhh96LvE7Cy+R/FuL2RD3SH5de6G9c75O18zbda4ie
	 xkZsMqBRVLP1l12Od2tui5r+zTjSWzwPr5eRxy1qhVHymIMF8nIPclNxbz42HH31Xdyi3
	 0tpp79U2j7x+qieujdIYIzfBGqGw0GYanXpRkm5YDPCNOf+zGKHu0BxG8KMOHrr5bKzLQ
	 WPvo0pvbYySDT2rc8X9AOQUlUHVfyVPI1UI0ycIcGMQNoW175Y2ItDLhWOavXAXjMuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=y1wBOCDORBWdotFX8NgoGQ+BcfDdXN+Oz/yS6GJcHbg=;
	b=rDkr+uXRKONJlVZsf5GtsxNbY9RVSO9X2h15SOJD2Oho7WObmMlbAUnaOBH4zRnTdDpz
	 NksoDGpwf7uZRhwCr6Mi4g6SGy8B++MkNI3oNkVKt6zS71i2vOBd47wjxh9btDu5IZtIt
	 lijHP792aOmUGpokZY8ENYBaO3cwtBgG6ravIk80KBbzEUC9PmqxgLlMy8yNR/VCSBR9M
	 GSRR+DTaCQzNbZAbzEHEzn8+5JW2WxSfzgpAilBVowg1CC06BOChajfjSwJj+RmAwGctb
	 BucLrhCJ3JkCYXjo+uenojTxhUMmY2As5m4dagTq0w6DPrBJ8tVmv8e4uapalArgfAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WS+XZYsS;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0949A606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:14:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0949A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WS+XZYsS
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso966962f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:14:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797405278; x=1798010078; darn=vger.kernel.org;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=y1wBOCDORBWdotFX8NgoGQ+BcfDdXN+Oz/yS6GJcHbg=;
        b=WS+XZYsSsBi8EnKb58QCR9Iv5EY+SRCeSZBerJvQxGWXLKaA56l14q2l8JUokOWkTA
         L9MGz5X1DIlcl+yTXov8TVFd2/FOgyWcmF1NS5cePE6J/9jFLGwO6c61YmuCJbJEeU2d
         ZYD/q14aSsWGPOtFWQ8t4NzVhsmUZO5bnCDj+pE3jCVr010QEWkikBnr9Yb5SWNvoIKh
         7n6fZW4VZ6o/g/ucieztSvflKPx1eB0sn4IRQRA2w2JHaRFb5yct0J9vIIGK0a5OQvWg
         v/GWmvT6Br54ZHHZZobMHm1JAs60NCyoYTg1gRLNIUce2Kb6QsVrMh6LIpnz2updcT0D
         vGuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797405278; x=1798010078;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=y1wBOCDORBWdotFX8NgoGQ+BcfDdXN+Oz/yS6GJcHbg=;
        b=XKXIHeRAeGdwLqwdRf/nTQ3oV8quUqV0EmclfWEF1+GdOcqr7teHJg0wioUzgwCfvh
         6bQNfVHNgQcL1CdNSl4vN7D9Es9mG7yZfkD728/IAAOxdLRG38+TzzjflSNJ6iKWtQVu
         xd34TmutHSg8AhHKTFP+O0iXVdUp9ngM0RfGJ1+S7DHf4KSbg9iC0VzoE9W9+4xOhcLS
         ck5RI8E0WzSUUxhgHOCXggu/oz04eDObwNqCxEVoXrw5lUdXOvVSC9CPohnv78UEEXxh
         WX7ynryc4NvvOEkQDaOIzxqGXv5zw5lNb2Zyh4tAlBvqgY/jn48DTjdxPBBwNYNFMwGj
         OntA==
X-Forwarded-Encrypted: i=1; AL+hErEVQ02aqaZMHysPxcVawHOuy91zLy+wEkdP2CwOrUYyRWgJNtak86lcq0RZT1wdSbhgM2OHcXpniKq8PPk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFES7nJN8+gsB2c+UTcRNueiwi+iK5N7BWjgqlx+o3V9ESoMOxW
	ULjlVRSUb1ghWjy9MLou6B/jdqrOSaYx6IZ1xXrfd0nxoAVbswE74AK3QhmBASIsyIxTQw==
X-Gm-Gg: AZFdTZczdRJ9Kuw5H/33nHrLy1s2VI4qPQeRN2e0qHzLo7kzFk3i5bwgGwMHGw9HpCA
	LeeJ/qQBtQKYQd0EBZcHH5DXDiB2n30qoWEA9v9H+bwWxvndXNPXyFg3/7+RafGv5SAAJ0u70eg
	wrLv4oFR2EuSXKgCbgRflnSFQAI76f0zK+o6CvD2aviiS4pEcFAzM2pjXOlHACthtIwYzOHTU0J
	B9DmotHUXUDcHz4GRT87NpEqDg6lmlGCbMFLNp9x3DauPXYGxDNCo7JYYrhwzO9eWMlQdlFVCac
	YkNa9mW5aYdQkjCTVZRHpKPLt0QmbgYweqmgxQuvmsnChORWLfw2JxuaSEiXYMj8rcGOOjrs8DW
	b+yFP8YagswEwut7QfHPQ1Fm3RQS9I7/pwy7AL9iSj+m4084noyJa3ADIUAhMg0qo6thdGixjYa
	GBeC8DeRBBxiO3zc60NpJ38WAgP42APZVqUmlD8dDIjxJimW1171bSxJAyATVXsNVSngWDDKVFV
	TfR0CAE8qPbw3059OVwtfIki+Mbrfcq1fvZGx6ABb2hFkbrgRhw0cxYHaDhHNcdSnuVH+iR0FYa
	pHKcuXNVwz5F8BwEDv4jQN3G4koJD8p0HJFbyD9SsxEwAqYrFw==
X-Received: by 2002:a05:6000:613:b0:4e8:f317:f840 with SMTP id ffacd0b85a97d-4ea5c13bd2fmr3243370f8f.24.1797405278046;
        Tue, 15 Dec 2026 23:14:38 -0800 (PST)
Received: from Oarchx1c ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm3686044f8f.8.2026.12.15.23.14.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:14:37 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Sidharth Saha <ssaha2000@gmail.com>
Cc: Louis Chauvet <louis.chauvet@bootlin.com>,
	Haneen Mohammed <hamohammed.sa@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Melissa Wen <melissa.srw@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] drm/vkms: stop the composer before the vblank state is released
Date: Wed, 16 Dec 2026 08:14:31 +0100
Message-ID: <ayI6MEUYoCkyyCRs@Oarora>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <6c340ea9-e105-43e3-b38f-b4dc71f1fe87@gmail.com>
References: <20261209161551.560226-1-oaroraetimis@gmail.com> <51ca0c6e-a060-4073-ae65-df49ef58b3a7@gmail.com> <ayHAwJlPR6_obiKC@Oarora> <6c340ea9-e105-43e3-b38f-b4dc71f1fe87@gmail.com>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Tue, Dec 15, 2026 at 10:09:12PM -0700, Sidharth Saha wrote:
> Thanks for the quick reply! Could you point me to the series you mean?
> 

[PATCH v2] drm/vkms: Keep composition enabled for concurrent users 
https://lore.kernel.org/all/20261129210542.53757-1-tipreaditya@gmail.com/

[PATCH v4 0/2] drm/vkms: give every composer user its own switch  
https://lore.kernel.org/all/20261119-composer-v4-0-5973fc9296ee@gmail.com/

> On 12/15/2026 3:45 PM, Oarora Etimis wrote:
> > We already have a similar series in the review queue --thank for your contribution!
> 
