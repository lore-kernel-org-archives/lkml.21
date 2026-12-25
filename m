Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798189532;
	b=5fXB9jzrLkOH+V/JzcOtm8dUipPYFf5ywwmulu7Hc1nSgMj317TXN3fALmzn+d5XsKaB
	 eshbTIlt7qhUem76pKuHfoSV9xGq/UT6K+/GszoaXAx8lohHdeIxeLsu2bKrXPG4xwUAA
	 hGYdt8ehT6XBVbI91LNXSVwAZPxuGY91KEvyKf1qpFTnUc47UyhOhADk5q9MI5JZ+KEl+
	 6/ZfR09+HyZQ1w1FXgPq94/P/XcQyB8JymSW1ZRqOwd+rQRKyu/ns9/DA2+N6G+pJIYTg
	 gWSVCWmQ/Du9uyEiTKJI9xFOjZOW3t9a59N0h8nje77mAboKaYdbb1QseCsiKo6OcCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798189532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LlYXe8xhCZxmLwQn7n9dF7k4h5IhYvH4pmDFWkn/0Es=;
	b=Nmx2aek7P5ldqhcfH2n7VlimUd5V7kIgVDIKtC887ClMf3jFVzpdoRNoBbPI+YJ4JFdV
	 wnLL6sWqS5wveIDDSHlB7yt453W1uYOm/R0W56o5vOABTsDI/dPdjcI8bsW3N2Go7/3le
	 rZcUog9G+VQS2ZnxzXsoOFpseRRmYeEs8q5lUx1SbiMiEHRbX46xFV01dc3dGCgPKvxoc
	 JHBIwzGln4yMwzvY8lglHItk2sKfAm0AiWqDfuUAbXcdxApu3jDItIhq9WsPh8uSfIgwF
	 WbVzQ2pKgO6ngCt4d0CLXDTyqq96GML927TzRbP1jMl7E8DHubMiMePAqwYm/8SB/Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="sCpdTQy/";
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C3A1606A320
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 09:05:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C3A1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sCpdTQy/
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f59c999af7so25379505ad.2
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 01:05:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798189531; x=1798794331; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LlYXe8xhCZxmLwQn7n9dF7k4h5IhYvH4pmDFWkn/0Es=;
        b=sCpdTQy/HNjlXWCPNB74AGT90d7EVYT720uaVyIwyJaDFaPavBKQ6hozFkBgQeNbIF
         oMf/61fGM0O02ELOSW02yJjzr3pna1m2gTdSR97PyPTD+DJXgwz/Kf8hTjGTIMrfYf/i
         IuYW5QiA+mfPtrCAuUGwpEiQCR/sTFCzhbairdURcn1mP0ki0ylnVddwfcnv7CXnrlT3
         XNxhkm352XxphKS4wgPpkPYwuUZLWmP+awQgbn9X8GODxEMFFZLVegxkPkAa3Wd2DVcM
         L9OJl5xLDHVNg340HRUUdTet2pfhX76tT3L5mE6Kjlt7JjWyx9ZS8jaftHnE9wRpUv2M
         gczA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798189531; x=1798794331;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LlYXe8xhCZxmLwQn7n9dF7k4h5IhYvH4pmDFWkn/0Es=;
        b=k4Q28y5X/28dZiqJDvBaweMyaBY+m6J3nMKbRMV+qNyO5mMKoOVvWEDFJdsU1Bba8P
         cMwoDfVjT1CD0GsbWBof4ul7IIsGl2UOkycabGi5uXSCcjV3tlyxkbqLwz/n2dYzEjLT
         C6f7PuUAdtN0SNJ9yLgI88Oy+fmv5+Iqpxf32XH7+1tH+e5Bu4EFgmpz7E5AfnAR9z/P
         kZegaLlDvNKKkKcXIsYvvXyZ8AGKFU2U1+EjjNTbYi4t9S8agER5QbbuGjU7a/15RDtW
         0ZA1NOvxL9i89lSeOj1RPoUyOfiZtc/IOP4uHmMi32eJnrMD+TQDJyOM51etqZ9vEE+8
         Zi1A==
X-Forwarded-Encrypted: i=1; AL+hErHkc/Lto6zv8KYG86RWUiJR6BdGvndVbMFhvt8sWl9q7QPSXGXQdm/lKMgIGeF5WL4J2Mb/6wiYaTg5crk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkrTehAMnlgmrApQ+tT0HGxE0g20FlVO0fJoboyuP/KGxrhSDY
	1xh9C0KY8/NADTmtz8F18XXVo35ftoxXpPrvFPJ0MclV9cT58wENbDKQXmo8sHC8
X-Gm-Gg: AZFdTZcTqtfLbm5A2YJXcOFGZizOltZaAZH4Acomk4yk0aouNU9ACbU6ufuENRU+AYc
	gsFI2pMM2uimD8ALxciuRtMJ253tnmcGE6hUmu1LqsbspvuAZz1fRXFh9TCSDEp/2xNq+vOfB6e
	eIsbr2+nRmR7qFlpawbbqBtiR5mfzjjGGMCjYfwyNOAaEF0K7jj/SkmsM5BuTVhLROsp4rlvJzH
	KC5XglcKfIunpu8ulX4HZQSQVSKf/uJVXR96Jg7FHsv+T+XyKJzhpl3z5VrFzR7nBNW3vp6qrK3
	8361HlaByAwp3LCBYLsms2eA3AP8YQtWdJZ/uTZYAAz494IEHyE0XoStKYHunHcrqcdThdthaYZ
	5zsM9eptg4seFcn49SFk8DNCGfeUE4qqhVcO3ZScal1TAkHxKkXFhcmR5Vonpu4txutrrSZHbzV
	kuf/HhiCdTF6TCHbhj+bEvBeztcu2BRKWfuMN4qdWivnx6DgP0v5KEMFYYfqjMblOqlgjkxYMv6
	2fcsdrHiw+fpK0Nkq2An+TtRIVzUxjlDKhpECiJymsovkZ8Fi5ri/igmaCbFn5Z3F+D7OL3BxWL
	g+/IdXXjE3zILIlfalShxZNv7sp9ANCDVNEA3Jyhbijn9A==
X-Received: by 2002:a17:902:d54f:b0:2e9:3dd2:a8fe with SMTP id d9443c01a7336-2f7722e886emr102084225ad.21.1798189531281;
        Fri, 25 Dec 2026 01:05:31 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm131096235ad.19.2026.12.25.01.05.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 01:05:30 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>
Cc: linux-unionfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC] ovl: converting ovl_iterate to shared iterate_shared?
Date: Fri, 25 Dec 2026 16:05:25 +0700
Message-Id: <20261225090525.468519-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

Hi Amir, Miklos,

fs/overlayfs/readdir.c still uses WRAP_DIR_ITER(ovl_iterate) because
ovl_dir_cache(inode) is shared across open directory files and relies on
the exclusive i_rwsem held by iterate.

Is converting overlayfs to iterate_shared (with a dedicated per-inode
lock protecting the dir cache and its refcount/entries) something you
want, or do you prefer keeping WRAP_DIR_ITER for now?

Thanks,
Cong
