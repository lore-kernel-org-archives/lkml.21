Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.128
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796375572;
	b=T5faE3or9/2QNnbIG8M+x7H0q/8utbMHLTrdq7Qh/WfjGB1x03Bx7YcKKnVCnXCrfUZv
	 IGr1A8ooFiUpZlFN99RDesxE8lZERC53q9NQzgcIS+jQJkfG0VfYGpu2hpqtBXynRXJYd
	 /Hl7wahFKr4hyvkTp6/mADJyLzJRvu6K/oCMGgB6zZwK1aLtGPbahg5dh3DwRPK1XJuDr
	 /HW6waJuMIcg3rto917kV9M5yIZN+F/6dje3WmRn64tkAqc9Mz3SIYgtQ2d52WoNUj/a2
	 sLE0OmCp2bVwBmBTqrBMoQj1IQMkhYsH2uPaR+R9HVYzw740FIRNdBilaq1koS5A7Ng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375572;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=HfsEMdOfx6MjYlBjsRX3BO8mvGOWY0FOUj7R4kTuWRg=;
	b=bFqnDwWe8pkrJI02zoHZrQX26xzVGzo00/Dt1sW657etWT5ulMNLYVGEUaviPOxe5Cp2
	 t+QalnAnQv+RnltHX6tIhdnD+5K6/ZSxUCmbzReZA0U3C7zJdLEmunhL2idrx3cGKVJRM
	 AdE99n05q9MOSr64lflzU4qmLn2yHY6bZsetO2JfCWJ42ZrN7gEBQ0py0v7rq1eTO362d
	 wWcV1USJu63kqPCYbl0YP0Go17WachJxV9/EhfBKrFekD2j01PClWg7Tm1kEoAXDYkwDR
	 PHeg3R/pZ1B75dAf7VI90GcVnFKRumTnzg18hRFbDXn/GCd3tGEfEfCLMN/JiM1zQkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BRRPpOEk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.128
Received: from mail-oo2-f0.google.com (mail-oo2-f0.google.com [74.125.231.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CDAE606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 09:12:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CDAE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BRRPpOEk
Received: by mail-oo2-f0.google.com with SMTP id 006d021491bc7-71af372c22cso90150eaf.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 01:12:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796375571; cv=none;
        d=google.com; s=arc-20260327;
        b=Mvc6GNYApEGnsUKVstayrjPCVj7MOfY2aPsh1+KUyyYFwmkb/HDH9KOGGpb4jA3+fh
         iMSIuQ00zE50kJDk7BM74mww/131uHt+F7BI+2Z5WbP4YQJWETBPLT0uvX5OpMBPLbNh
         luUG0tP4Fua9J5Lh2X5gtuxwH0rl9LVZ1IazqY/0rcbJ+NufKyobw0z8l9f+yLh5xf5A
         jB185YnKqy5x1TfmG7LFQy9U38J8TUxme0+rlCDYY47LiibWnDZMFVSaDjcmp18ksmk9
         YpvbpH8giTUeGDUNASSdYyNcaqIAOBdonDvINPoOFMfQoUkMN3AH44RGPlAStRrH6R7w
         tdJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=HfsEMdOfx6MjYlBjsRX3BO8mvGOWY0FOUj7R4kTuWRg=;
        fh=B+SNB/l8SIqRimvtNwNW8WW3qIHa9D5Mgp0FT1bgeko=;
        b=qA65c2SVggzaswwWKW6qFiCbEETrdPvSDPuFGGZDKl7YkqxCpT3/Sr3135zXZxlhJY
         o/rxrGXbRh9WzDkqOdjP16QXNZvbTyETZeQqj0VqPnAM2EdZ++Ss3SipUbOsJn/aLTwr
         KIoDgO0nixXxKVFlluzqmYXrjuch+xUqGQ0bji5GvplGV4C6LxAyWji4FVzKvFcBOcZp
         JmWvTFem/Ho4aRMljwU9JiGOuOUv2Gb3UaMh/wLWHHvGDUEjlgox/2F4M80BbiOHdyoX
         NpZoZpn10TTcllR5fF9m3g967PteqPvO2tlZbXnZY9qAGtkM0KvOyHUs8UQbaux+pgt3
         6efA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796375571; x=1796980371; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HfsEMdOfx6MjYlBjsRX3BO8mvGOWY0FOUj7R4kTuWRg=;
        b=BRRPpOEkxrND7mn0VrOCq+KQf3lAM2HQx1oW3mH5lP+/Or43X6bdXfIfozHcuc0Gcl
         aLdF++Xy0t7LiJlxgsM7WjT5rrZKrkhZb7ezDyrd53tklMsoEBoDYae3MgNq5JkqKP9J
         8dVQBhtkN/D3697qZgKHe7DNbWatj3670tpW+V1vEqjrlyK54+AdtGJ656HbiuscmqVr
         a2Z2i+tj1J6GQOmLtrixiwC+Ufhlm6Z7+mZ4j2b8ifrHs1DaMWwwtPcUkAXGKyvFTDeu
         swfKLNcZwc7wftl7pmVfyjNdsKjO3aG3JYNSivHICfErCz0nGoajExRwype6tNiWZDRN
         Upzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796375571; x=1796980371;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HfsEMdOfx6MjYlBjsRX3BO8mvGOWY0FOUj7R4kTuWRg=;
        b=Z0fLrBX6MzbOfkjDbajyBG3QEvtdMt/xJ/KIyhMy15syt0fc00sN+m9n2pyE598Lr+
         YNa4TgWGT8/xnMczcRtYnU3hRXqDBKnEAqMm+M/nee+mFlAtUArEWir/KlkRVGJ2rimA
         PR7dGzcU8JSxc8g6VkWOHWuWh7gfwNwBJP8wwEmUKo+HxERClr6/N3t4RnPx2zeUYf0R
         aOb3OkNaL2cbEBpHrutDS43QIDAewQYj3CzFHXJOW0hqvBIY+80Ss/K4WrRIlCKqd1YT
         FaZQUkaL1K8zJZjEHBi8hc0aWg0NMeW/IoPHpmyjQw56YE1lKHL8XUZssuXoLj8dUfD+
         +CAA==
X-Forwarded-Encrypted: i=1; AL+hErEaG5+xk1V/yi+5Sil8mauwoQ3Zy2NyCT5C5/0MTWVmcAo5E81LB0ZzzxZ7wn7TslPdY0vlCOSxV+OLA/k=@vger.kernel.org
X-Gm-Message-State: APuU4Z/02XaS1yV/2uTe+MPaDcwOr02TkHlZfbKf66FvkclKtaQiJhZi
	6C5eEmnXRKX3hnSqP1qxqKZMdNmOw2QcaVzXPTBFLvMmiA2qko3PbnCnfzG3yOBwLep46DFxE5c
	jGi9/UwJbO7Uwm/F1KXggunfU0Z3RkP2YofeeDUc=
X-Gm-Gg: AZFdTZdu/F4iswlPnBTq4cR0FJeV8CNxtcdyKz4/I4sj2NzuNUZEFLnHbtfYHG1byHX
	wJFSPgbDw4xtm8gtwjDf5aQ4wNEBexFIx6XUc8WKRaBZ7kTaV8eOnnlgrIVOkC6mpoIhhcyTYna
	B2ER2swytI8k8yqo5BTCns7CsP0lv5smHY1O1txLIeFEJbLl1IQHW7a/DZPnD4I6zMUusGMNwIj
	RYkb7hA1voz1j2FlZEjnxliP0PFxR30df/ZLPrROtUnV7pgKV/bkre+KKxaD5OeUDyXMTn65vHz
	erl1WoAhNyWyBlfMICuoCeXszZHuSJh2cZe89HKzkCDAYIHP2sWb+7HvKeYkkr4hBzTya12FyX5
	af90BZz/1W6RIy6/GYOKJviC8x/cB6mt16c0Ycz+3WtdIpWth3ZT2caWI8Ka7mM7v93jxEFVEja
	eo7onLS9Jox1avvhTZFZQIe9XZkkdkoVTvJqi2E4k3TNnbpgQZ6GuW
X-Received: by 2002:a05:6820:c5d3:10b0:6f8:2e98:cfe3 with SMTP id
 006d021491bc7-71bf1ad12e4mr786559eaf.10.1796375571183; Fri, 04 Dec 2026
 01:12:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261103080846.55656-1-dennylin0707@gmail.com>
In-Reply-To: <20261103080846.55656-1-dennylin0707@gmail.com>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Fri, 4 Dec 2026 01:12:40 -0800
X-Gm-Features: Aa3M54rErx7txE_Frm8Jfhy7SgDZvJxl8I2wouIC9O9q8K4AwXdQH-mpyn-VqwA
Message-ID: <CAGEkeHdJRE7i2vkZ-TVZWuaX58D7k0BN7UnFN_EeDEfZr6O0-w@mail.gmail.com>
Subject: Re: [PATCH] fuse: clear the old EOF tail when copying past EOF
To: miklos@szeredi.hu
Cc: fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org, shawnq1@163.com, 
	jamz@amazon.com
Content-Type: text/plain; charset="UTF-8"

On Tue, Nov 3, 2026 at 12:08 AM Hungyu Lin <dennylin0707@gmail.com> wrote:
> __fuse_copy_file_range() invalidates the copied range before updating the
> destination size, but does not clear the tail of the old EOF page.

This was fixed in mainline by 9b82a8aed794 ("fuse: zero the partial EOF
page in copy_file_range()"), so this patch can be dropped.

Thanks,
Hungyu
