Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974448;
	b=T/v/6LrRXtQkS3B3dzx5kJsddN8I1ZWzR8d2yEOlN/NuerOyWzEvQGP+TEbetI7NVhHC
	 8jYwdTkRzD/2nsdLybPw7Ke/ePxMmXn0ztkmwJ18IUawtdUppcTe0HA3QDhNHPEhEw/tK
	 LvL3qIQLWcMlOGy9/g/3R/2Y23zH1KAi0fUqEQhG+Ljlsq5aiNL5sMuz0xWnlo8/XxU4+
	 YerVLtA+5QjgdeO6v8LAvBJAIGnAEjO08zlYozBFQYZiTnZ4vAItSj/J3+hjg8HzrS9Xn
	 b552l64gpH3WPOIiFtgxNkfMkiQNtONqyE9bpao41zuKp0QiHk+qicgtPa8cYQ3gInA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=0X7GNLn91YjqviYS7SMC6Hrnh3ILNh5orBAaqQyP2ec=;
	b=mhgXqgldvoDcgLUuO/248W8K/bFtz5NqIcU2USAIJC7rAGfb3GKX4L459omrqKuvqWIO
	 Br6+ZfH5WNwfvRx0ktaMr7uG/cdrCDBN0HvF3ZXpufafy0eaXUV9U9XQufsr34T939PX/
	 HXbtHaz2Qx5raFJX0Cbsu8Qoi8zYuatbo8wSS7gg/5MbrbWqueREGrz+B3ltyR6WUb4a9
	 fDiqWvgtZAZ+/8lzzcHBciat5Kb+3Ul8yoNBxQcwRcPImUibUThHkfOqKn22Wanxp9Cw4
	 PIQvTvgxY8LUFlvHjrK9wqJKmirJ6tRDKKN7dckDDHNUpCyM2522XZltDxHDdZEXNZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=anzskgwa;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B689A606A681
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:20:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B689A606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=anzskgwa
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cd66551e02cso1389897a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:20:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797974447; x=1798579247; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0X7GNLn91YjqviYS7SMC6Hrnh3ILNh5orBAaqQyP2ec=;
        b=anzskgwa7pRXeNNDwJVAnat/l3cxgQq9j8rzTcg4T4z2UuO7ksg9O/Cm8CeQ13whv4
         P76s8P7OGKK1RIT4A+a8l8UTw/9wnbQ0pTb8N0nGLnZ51dsCHSN0JjZbHRNDdInfF5Wj
         I6NzCC/3vEHidgqFElGW0vvmc/+M9D2fB6CeOufdQ9KgzQXhLG6PgHxYrje97NYsa+wW
         FMfqP82QL8BLs21bl3lQeMLRpzx1Y7wzoRYGz4PJiIzQJkY5d0ReGJfsQcWpLmoFca0R
         mwwqa4j8qid3WYa4eGLBqyXIQJ5miZjluX5HrE2QOkq8h4jPAl5yb9yNV8aG7zEUGyvM
         fmqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797974447; x=1798579247;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0X7GNLn91YjqviYS7SMC6Hrnh3ILNh5orBAaqQyP2ec=;
        b=fTr2RPMNyxiJt2GpA68SwVwKH3JOKtROkhaVpdDZ6oD43coyuT+n0HPsOWR04wHUqa
         /RQSkSBENu6mUxiZDVgNGbmz/vh6Oi+1n+xpbiUz2zf08Xk7CUdNK9nNdkHTPteQQ6zY
         u2XVRg3nP2952hS8R+61Eh8Wlc+Xo7qK8b9Bplb64d/t06vY+8v9SlSdh+6jBKyvQ1Ht
         KmQKR3sFbkEIYsuioFMzg4OV8nAuxkROXAOcfrQNUMZpfaH3GA3zatczsr9qR5Wpu5XB
         KuFecECNfa5tw3x6pmiIVcUDVRAy28V8KTKlzwFlC8H4Mj4O9vVyGW/zTXZm0Mz/CLTT
         ojbQ==
X-Forwarded-Encrypted: i=1; AL+hErGWdbhVa6HGNqTGmqDBmT5BrZfjtWFlTAo56Tgfe57PFlMoYTWGnPlQMgRsHQlzZIjfs7ZUzJKQtLUyvD4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6g7i5IgszqUgvVrKQCnMXVa40TjGrWyLzyDkf3Ya+F0c76IFz
	q6X+FhewndrcKo/UfauHj5cvYZbPriyfxEmXWWauVUhJ6hRFY2cuH+6qZ/BIvHmyS/P0f1OqYf5
	cIv4BWG4XskHtv5xmY1KIOZzwy+We16GyDg==
X-Received: from pgbeq14.prod.google.com ([2002:a05:6a02:268e:b0:ce4:3d55:2730])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6300:218d:b0:40a:4e99:50f6 with SMTP id adf61e73a8af0-430de5e872emr3396368637.69.1797974446922;
 Tue, 22 Dec 2026 13:20:46 -0800 (PST)
Date: Tue, 22 Dec 2026 21:20:46 +0000
In-Reply-To: <20261221-kbug-l2405-v2-1-cad4488f5af0@illinois.edu>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261221-kbug-l2405-v2-1-cad4488f5af0@illinois.edu>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222212046.604718-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2] efi: pstore: Skip variable names that do not fit the
 read buffer
From: Priyank Rathod <rathodpriyank@google.com>
To: Weidong Wang <weidongw@illinois.edu>
Cc: Ard Biesheuvel <ardb@kernel.org>, Kees Cook <kees@kernel.org>, Tony Luck <tony.luck@intel.com>, 
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
	linux-efi@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hey Weidong,

On Mon, 21 Dec 2026 16:42:27 -0600, Weidong Wang wrote:
> +	if (ucs2_strnlen(varname, DUMP_NAME_LEN) == DUMP_NAME_LEN ||
> +	    ucs2_utf8size(varname) >= DUMP_NAME_LEN)
> +		return 0;

+1 on Sashiko's finding.

The length check itself (gating ucs2_utf8size() behind ucs2_strnlen() and
rejecting >= DUMP_NAME_LEN) looks solid once that is addressed.

Thanks,
Priyank
