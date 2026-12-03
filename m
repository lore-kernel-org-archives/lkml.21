Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293973;
	b=LUZ0yCtl5cI8Jd1yru6w0kdrBuule7Du7gfuf/XZADz8GcpbF7tst+otA2BGrU72DMaQ
	 xW74GZ4XiGcyXrcL5jDKgPeSvVKHd0EDJqEBNhp/eczhXM4Gwr8WKMNwpHoESDuylBOvC
	 sK8v4+Y+/ZASU8C+VfBbMANMO1tQzb38CSpDecatyFCHOuvGwLjEuFoR7+RKLJ1LK0xJd
	 s5hBgDnTAKf54/g7SMR2PocKip/oWvwbhA8wJ0SRSq5Q8hkZ6+ASCq0qz2cXnc3D5YnoS
	 m0jQ7Qx5iv5O6By4pUF+80D9zjiwJQ/wEqNLXZzgbydvPDjZVjNgyG6v7hVK1P6P4Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YdumZwDF/RI5xaUI+zugLTci/Cxrxp3c9o7x1Jb9SvM=;
	b=hE6gBuICc8i6HqUC5xPCm0DfK+p6sG6e5e1y+8+aikB9fQ8bjdyj8R08fFt2H5rjbXda
	 0Lg/ctIvlCDAKKT+p9QDb/TRwvvJmZxkKRZ3B2JNMgQhirYSPGosbx2Mb3DnOikSVgLln
	 hMqcr0Ki/uyJQdO6IEDFUSOINH3aG/uTamv25owj+UQsOduXqQU/xg+cHnueWgydEqslv
	 D6Am+HShGn8cz78ObLB7wo7BW3iC5wjjayKTlWPgI0My7pwSxZp19xyMnMB3T9tzsXfOk
	 wl/x+Ht1JTUhImXTui5Qd41/eWU3v0TwH2hHizCpNbKvmUaTSUzwfqUKfcIIGCp6acA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jynIt1W3;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D6FC606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:32:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D6FC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jynIt1W3
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-38748027e51so175161eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:32:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796293973; x=1796898773; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YdumZwDF/RI5xaUI+zugLTci/Cxrxp3c9o7x1Jb9SvM=;
        b=jynIt1W3dolN4kojrSo76y42oUF09v4h4n9KiR2vDUyL3u6ak7cE6ZjdQQybr+D568
         6otF0fxutu0nq4Ru1KTxSsnbTpw6kNyUMLJ7rCbs4GZDPLmmbGOi4yhvLv5ISaNoytL3
         VJA412CFwQKOztRYCf96he2Dw7l/6ySz4GDZrQiUpwMJodbOoCp1JEdzChSBE3Hkj54u
         v3facqSzLJ7gRpxV/lKBkRUdXajUUyT62goiRxxPFsqy+mm+ciUm+9o6OzgqONl2iTFF
         zbfRkIzPRc+UtivL6Hbyt2DC8JZN0OfB+t0cPHl9knahzqgNQFA/sToDwKVnNlpNJ2Fo
         +EMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293973; x=1796898773;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YdumZwDF/RI5xaUI+zugLTci/Cxrxp3c9o7x1Jb9SvM=;
        b=ZKwoLdv11rXU58hAmSGVXZcPpQKatgwzt7bTdZ3lfk/RWIUT/cu5MVocPTl+tmdYXN
         c0k3ct8cIeqGWzwClsZ0Fpe2rpj/JSCBoZmAqCyiJ/yCt2/bxlji6BCvtuoq45to7i5v
         hMLJJRTjbaNheBW/VkUC2DC1u1Ytnd78Pkiikqk2Dq+OnJYJLVHC9gMp+2GMXQHJoTUA
         QLSwWhwWvAKE9660ygH7hNmkyZO+3ya/RJHT477uIy7NUk8JyYqu6u6AFmp0xjrXMvlu
         xPLx76/ToStgJ9xeRW8C3JafBswYSjDTlmmQET2nHh5KLjUGmCaT1HHqlHZ2T/rYNlCo
         0oiw==
X-Forwarded-Encrypted: i=1; AL+hErEplaOEaKioGLarZdLMBMSx/EjnWy0wPe8olMSq3qZfwujAWjHxFFU/lzIaZVKnKPnlzVdPA144LXYvT5Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z9o9nQbgyDSxJ9agnPrj9pXLb6BStpWniosamCB9Ho9AusFuhCw
	WJk+rkIiGlPCe5Q15vxgDt4jCN74w3ywtLDMc+7CTwvtGvJuXF0ue7QU
X-Gm-Gg: AZFdTZc5B9u5jATriVA0e1O+agEt5/KJAhDOBN80LDOB0UX8Khy0vFhp0KcDgm9XI63
	4wG+w9ybDmxMx9V7IpFzOukJsdPtBWKU/YAKUwsP8wUL9+dbvtyCau2CPij2y+OSYA9QOvZRJDO
	f1JQHNGHG9Zis9+czsWhaqn4JxKDYlMQ93CqS0pRExzS9fv5cVJtOxUzvRGWDQYACJSsHXNtbrJ
	/rCwFIrJwy/w36J8acX7Tj9amWthqBoX8PUz0KipN4S/ARBbjuHzs7y7d3Q+ehK/kCiey76REmh
	dRdGmxHnpcPGUyb70xhIBnltlvt90pQXzsSzyPJLmXps4MjxFFB5y3LRPsxgOKnzlQHlVp5SWMe
	3AZ6ppTt5r9yMFPHvWpGdHhV5M3Jgnq5hPVvEvRBhN0Tlpi9TWtaPZSIpKDbmCAahQPz0ubga5B
	BnGB3XcTWiUnfJJ/JVbKQ6cvIQIfu7DSfE0ygIwFgaVkywhTi/tONMfZdpFUHYqWzfSsMHcAkG5
	uUssgy+jDmiziJeXCwHm3/ALidhGux1Rm/FAjqaQGE1BTw+BMGWgKsrlJ0XzH9NklEKDi7bOXTL
	7zfCL99gWdm/rugJ1aCl8E3+wEQBE7MkWXLQU9zY6Hj+sGdsks+0AQeH
X-Received: by 2002:a05:7300:c00f:10b0:384:bc32:fe6b with SMTP id 5a478bee46e88-3856e63b194mr49536252eec.13.1796293972666;
        Thu, 03 Dec 2026 02:32:52 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386d605c894sm66843620eec.2.2026.12.03.02.32.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:32:52 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Oleg Nesterov <oleg@redhat.com>
Cc: Christian Brauner <brauner@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+d608d486bd3b7062bafc@syzkaller.appspotmail.com,
	syzkaller-bugs@googlegroups.com
Subject: Re: [PATCH] proc: use pid_has_task() in proc_inode_is_dead()
Date: Thu,  3 Dec 2026 10:32:25 +0000
Message-ID: <20261203103225.3927359-1-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axE00Wj_a4LVpH7V@redhat.com>
References: <20261202175210.4123870-1-zhangjiayi1014@gmail.com> <axE00Wj_a4LVpH7V@redhat.com>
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

On 12/03, Oleg Nesterov wrote:
> The same change is alredy in Christian' tree, see
>
> [PATCH] proc: use pid_has_task() in proc_inode_is_dead()
> https://lore.kernel.org/all/atObuVZXbl9n-zFq@redhat.com/

Thanks, Oleg. I missed your patch when I checked for existing fixes.
Please drop mine.

#syz fix: proc: use pid_has_task() in proc_inode_is_dead()
