Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573153;
	b=EdxjVh3DCHGbOIxqQw4h31IN8Ud014voDHbMux0ff6H2R/+OcwqNZUDSPxGE9jeSgaxB
	 2NsrBDe8v0UayFj78X1qjLzdyNlE1zjGqKdwKqpajOjkp2Ej1gmEu6+7KVwUm0DC7d5nj
	 zHOOIAAluiiipaciA9becbrcwTTmjUDoEYPYim4f0fzOkFWp0A64gFJqcbPJtlc0pkAci
	 q4ELiizGoImkES+dZZEbbUP8+zJEvPJT/AKO3laJ8958VWEnCp5PW0kknMdp54exfNW4a
	 oWXkcloonxJtrvTbJ76Fx35dSXV0dvjwKG5sVkFuTDj8TwTrFOAvu0xZtb/QQF0lF7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EWmRFMIyZw2lOWHHJuyV51sIwfZ/AKfnEmltWSNCptI=;
	b=xJjlcFBvxZGnNr8MyhjSX0GFVDkZ1dhjQCS/XWcBf28BIhUNA0SjRYEOOdYmQUUWNzoa
	 1IlS4MzIzNAvi7sqahQEJh0epaUUb1r9C1P9D7Ei13h/uWN0+Bf9k0G3tE2Z3rc0H5AL8
	 KU2gvIkyf7xpfel8FksfgItm/vqyotNKSZuwCBHmyy63Qc4bFhW+VV0Qp/qDu5g6Gf8Hs
	 sELURuTx/juGiZ3eHzMJBJITT6x1A3Cks0Bce5xk7gpXL95OVasxchGLuuc+NnDvK6CjL
	 b/ku4bB9Il8VyqOQ9jBMevHO6Px0tvwJWSkF9WOIIvdzuuA0KzX7BgSi/md/E04CnDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=pass smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=AN9jA474;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F18A606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 19:39:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F18A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=AN9jA474
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-9545d18b1bdso721081985a.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 11:39:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene.com; s=google; t=1798573152; x=1799177952; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EWmRFMIyZw2lOWHHJuyV51sIwfZ/AKfnEmltWSNCptI=;
        b=AN9jA474iVa4D3iEmnqo7DYuwDGMqlFM2EDK2hFJjwjuwjxGerJrQ0TltAleW8m4K8
         erZQmXmW9ILTLujLyBN6wEEFz/QUJkdnFSznvHPmIw+eaqPfyLQyMhQ/Lkta1v5Xr1b5
         QuC3EtC3O5+ZjEXCkiVGoAzxLo9KZNQjI1nPCycwBHrbhZ3kUwSCW4BWbYgROpqJu+IY
         WiV8PZ2tT4hGdOYo453sD0aJvPoQiW29tTNi+Rksv4mfr9UtyYe7bjIiNwkJbLUpc0sA
         2hcvSRI9SVR8c6F42Hu0VV5Tou3M9cY2NMvMOBAmbVLYp+k7z2ZYJCrEnKCc4oJpZ0Hb
         ivAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798573152; x=1799177952;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EWmRFMIyZw2lOWHHJuyV51sIwfZ/AKfnEmltWSNCptI=;
        b=VsprAHNsgAspesMxylkcLMgotBNHj30LqqJQ/CY48fAdJ0twZJZ01vABmO7nt+7ftW
         K0tTYXXhDPkwKZQspBOnjzp8uODHIyYviig08krm1VatVWECo4gYEFP9HPXlB5T0ep3/
         HObjocqw3dEPcvdH10mshoAwPBopCshEOmsnHrzTon5GN9MlpOf/ClLDBJH3dL0oxJrU
         fKeQzSuDXyQEZCAJnVKtxgnNnAu+VrVzBL1aVq/ClhQvlMBdphwAONSv2/jzxjcNMYPC
         2LsOgel5LnrSn+fhfSRkTbrdNTQU1uIGV1f1ZnrrN8VxQG5NyyK5L6hDmxS9hI8mZPsE
         sifA==
X-Forwarded-Encrypted: i=1; AL+hErFoO2QBaA/wcW/5njONHmyPazjSiiQA9OLGR7ea1QEFFwlImPjLze9hoAtzHfVdwWidrA+ocZCJOkNvRKQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdKEfglgs3+RpOykKN2KLkTeJhV01xtEN5ojuXkwW2M3v6dKGH
	uQpJeBRMCL2Dyj6usaVYZn4dVYQfXiVqQWN5nW+IhBLW1zabVKMGGxHeaTyGk7d+F5i1/uS4gd8
	Xq8lis70=
X-Gm-Gg: AZFdTZfEjEyBN98zG0T6HYais/PE3x/5KLcu0bIvAKVILiF18ZnaEevR/vM3yai/rzn
	gqYGK/WGDbc8IppQbNXYY0lLa5kAnVdDjXBaN+fljLZ6zmdIscKIY8iRDawtpYOq+/Ld2JAmRLU
	LXiwtIjmFHCGjTSowtvMehxFuUjPcY1L7mb9d9/1t7XUGGd+XBz5v6O05MnM+TqXVCTplfoTojI
	5yCVcx0ovcL7JoqhDCfU0UtY5lLcuZvNLj/mzYKg8shuB5gkFWjUnqiZ6RjBRo08rXjFA/Z64Qo
	F/lo08m1MINsVz2EpgwJkCPkorQM+tgp6eunJKJ53MSFURF6e5gPpOgEToizubnZMluz86G8MJJ
	VGWwTqCaWe9AfpVS41zlE8BhvKQda7WBj24lVZcpGD9n6OX9+O5ZcdQI23ov4OmqIzbcEMJ5mJi
	EuQz9C7e/Y9WQQe1KpLBz5aI3TT92y4XVefmw80U8W43SHpw38FOkfSdDVkwuEw9uknZLTRvQgf
	m4GGrEE3MhcoXRz6w2bocGzKvNt3Mw3kKafBQMODlrMi6wtwaTA6FJAwHSj9IRZpsYMJCVLVBc1
	sq5S61tup+vpoLUjpgKRrDp9BKrIRYeJXCKWZ58hzgz16dvJGltpRM2EfWo3GQr41Vc6rfwFjOq
	A0qf0lW4pVoYIKjkmqz3lofk=
X-Received: by 2002:a05:620a:1714:b0:94e:54ca:277d with SMTP id af79cd13be357-9562a6c5babmr4589762585a.16.1798573152029;
        Tue, 29 Dec 2026 11:39:12 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:293d:1bd9:c315:80d9])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9582b99f58dsm1389631685a.43.2026.12.29.11.39.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 11:39:11 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>
Cc: Andrzej Pietrasiewicz <andrzejtp2010@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] usb: gadget: f_fs: fix transfer buffer leak on early errors
Date: Tue, 29 Dec 2026 14:39:10 -0500
Message-ID: <20261229193910.71634-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

From: Andrew Stellman <astellman@stellman-greene.com>

ffs_epfile_io() leaks the transfer buffer if copy_from_iter_full()
fails, because io_data->buf isn't set yet when ffs_free_buffer() runs.
The endpoint-change and usb_ep_alloc_request() failure exits leak it
too. Set io_data->buf after the allocation.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
OpenAI GPT-6 (Codex) and Claude Sonnet 5.6; I reviewed both of them.

Fixes: 772a7a724f69 ("usb: gadget: f_fs: Allow scatter-gather buffers")
Cc: stable@vger.kernel.org
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on mainline ec4bfec84a86 in arm64 QEMU with KASAN: after 16 faulting
64 KiB writes kmemleak reported 16 buffers without the fix, none with it.
A reproducer is available on request.

 drivers/usb/gadget/function/f_fs.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/usb/gadget/function/f_fs.c b/drivers/usb/gadget/function/f_fs.c
index d003f85156b0e..f700ea34bc7cd 100644
--- a/drivers/usb/gadget/function/f_fs.c
+++ b/drivers/usb/gadget/function/f_fs.c
@@ -1101,6 +1101,7 @@ static ssize_t ffs_epfile_io(struct ffs_io_data *io_data)
 			ret = -ENOMEM;
 			goto error_mutex;
 		}
+		io_data->buf = data;
 		if (!io_data->read &&
 		    !copy_from_iter_full(data, data_len, &io_data->data)) {
 			ret = -EFAULT;
