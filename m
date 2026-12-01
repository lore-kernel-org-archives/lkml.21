Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796143993;
	b=ciigH/BZE0LS8Qfmt+sebQxGGPiyw1/jTueF8JCmz5NlT40pO9d4vg7MMpFGnetKdCe3
	 2qdTGYXzkzcT2oR6MocA6h1Eed0uh4h3DkXBS7nMw+g2tv8OlmutbmAXgjc+/1E7wqCzx
	 qgKTQCExM0o1gZGFQHDPebE15DzPWPLX5K7+vmxJNgNtmAi3yrDteg2qpLfMBVSOWrNnn
	 yg2QQN/0vfeCmvgJwE3YFRxQijr5je+kvD+0h2eVciuZk7QhK2ff7gJxLaPED5IIjderb
	 PjTNJdheWXBQZq/37wb1EjVjIogzmfqUboBFppRHs0hYmdRx9UX3tLHTp5YAf8MD1sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4zVik1EXdUffhBk/8s90OMcpewb7DR902TiUDGMXNHc=;
	b=24qIidQlCYqpytO5TbfAP5rmVFWHJU7BK6Ui04oe9ZgXF4Ti5qUGbi8KsKWdKU80ZdSi
	 g6r+GdR7M6IC/6iYd0r40N1HikD/ypikgckr0unUiy/BgOsI4VF0KLPG4w8NIw5hDiWty
	 0D84CvxZ0KvWIxd6q4AgZ3Iy3qTojUePuSkmcWrsMoCKjtKf1AHk51JlnRKFK0wW1gJ4G
	 3lffILXC8ZRMFU5j+iuCqT0eOS/ySoydQhZuC6v/l3xme8gcnqkkp9HaHtu+vfvIRuITB
	 mt/sJKsEbRm73uKhFvtOPy/1S9xKzt0NJdWlaWpVmjJLsiKLA+SANKyfFE554YFWAxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=avdviBv7;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71DF5606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:53:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71DF5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=avdviBv7
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so6792454a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:53:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796143992; x=1796748792; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4zVik1EXdUffhBk/8s90OMcpewb7DR902TiUDGMXNHc=;
        b=avdviBv7A1OGjokHX1GSkSoWinnbj0E0b7RuQewzNvI28v9AilcgvHiH69de9IKv1l
         UHdH9WGK6pX5CK4zH53615aMQyyijhoN5QP8KGTfxCV11K4Oui/JKhY+dFV3ykZohgpK
         aXyWM+SFBqz8ZaGW99J5STW/vQLgonAVsInrd+YE6ZHtUmmRNsgHZB8QRUvdJ8t3u9s/
         A4ZaIiEDDhZrSZ0Dbi/2kmqp/Xp+bDANkBlFXF0Ne0HwGWkjBmtSVMjvX8OzqWh2dJnN
         4xRjX2fUGJFdE3UC/jqbxuUnmTNo78hBFAIkMgZz7RqfjDFr/gnJgzGK6gbhz3lMgtTx
         UNNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143992; x=1796748792;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4zVik1EXdUffhBk/8s90OMcpewb7DR902TiUDGMXNHc=;
        b=CX+1Gj3Np6rWyBdNEoJ8EqzQAgobgQnrx6NNWhY24w9wS6lbuBjYuklyW9YP5JrtA4
         56KxhpDrMY8Ea1zr5Y0QS1yo8zA1ucl9R+MhBwWwqqB3U9yj8+Ezt09BEGwBmjyi6uKE
         Xp0SLkSZ3g1vRF+AFZ8rfUh/eQXpIeUhmqm+CcVH9RDiteNihfyZx08jIOi1cLrPs3ov
         +kjXjvVFlxJaqitloaYj2tZ7S+Dqmzb0Jpe6TeksIPDKlnDM9t3X0Ni7p5Z6doyohNjo
         VIKXBRkd+HopF5g3U52zC8RCNwVu1+uwUeSiEwQ6js3SGW9u/1IPqguJM7ygIyG5nrOL
         HVaw==
X-Forwarded-Encrypted: i=1; AL+hErGtNDg8MtUTWkXqty/1FXMP7440s8cvwrh/SB6IrwbcT/hpwoHeyRgVuym0R2ejzNZIf3VYFqrT65P/wqc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8u3/4Z4tIYW2sLnsBWAJMBND/UJKsYoZqPy1Eem+t4Eub2IXr3
	X4XJlMvEI4h3P97wRKuPbyEr2TKFMK52KMakAadm0bajWfyNz5KGpe2e
X-Gm-Gg: AZFdTZf41tpxCF/cfJNSWptaogGAUGQ1CfJarMI7tDWyArUST/tJRvrmIODq+CsEdfY
	Ojp8lceFVgF/psEaCfr3+OMbrULqaumthUkC54SbXR4Du6BZZXwqYva6OXditB1BbJnUBiAzRLC
	mOxp3DiRGVcowZ4Q9FSG5Vy/9zeuHJc6wHcwsYIoM4ZNyNh0lZfGbSphmvtTKIWh8LEv6BBHUbr
	zE93d+xDHrJS/WBs9pcmolVP2wcHsqXGT0kPOlh4uoEDIjNlFB4+FySIms+RUblVub5P5Uj9cYt
	9Jd2M1BhZ7fGaaPOZ+UU2si5nPT6oEvzcriBGWn0KmPOcbOpbANitPM/j/zl8ByeJaozW6Zd7p2
	qYD7T1EGiDnRMP+sWZzrEyg5RhYBlPz/wegcL7Xw3w3r8K/kkDhVO8DbsL+dpyCMc2XSOc0r7g1
	lbGxP8qrcBLmNcr+R9O6AbAt3EByiaiIMn6Y2FuXLAmaVULgZzRAD8BvSmYwHeocEAl9Eo8kjQC
	3n36RAnLO4GEU8dZzF0xBMwuU+JJMF9/J6uBo8xwQTj7qugFWiJ7RXzSxEsowj5tPtJV9jEHNX/
	Hpf2ROYOJOqWmFGl+rholGJb7h/S7Zyv+Hzqtf62ZwmpZjxJzwsU
X-Received: by 2002:a17:90a:e70c:b0:3ac:aa8d:19ee with SMTP id 98e67ed59e1d1-3b41cafd533mr37694142a91.38.1796143992427;
        Tue, 01 Dec 2026 08:53:12 -0800 (PST)
Received: from ubuntu ([110.9.142.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad92c07sm59558436a91.13.2026.12.01.08.53.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:53:11 -0800 (PST)
From: Sang-Heon Jeon <ekffu200098@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Harry Yoo <harry@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>
Cc: Christoph Lameter <cl@gentwo.org>,
	Danilo Krummrich <dakr@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Hao Li <hao.li@linux.dev>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Michal Hocko <mhocko@suse.com>,
	Roman Gushchin <roman.gushchin@linux.dev>
Subject: [PATCH 0/3] mm/slub: two small cleanups and a small fix
Date: Wed,  2 Dec 2026 01:52:48 +0900
Message-ID: <20261201165256.1286791-1-ekffu200098@gmail.com>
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

Hello,

While reading the slab code, I found two small cleanups and a small fix.

Patch 1 removes the always-true check in calculate_sizes().

Patch 2 uses kmem_cache_alloc() in bootstrap() instead of
kmem_cache_zalloc().

Patch 3 copies only the requested size in kvrealloc() instead of
ksize(p) bytes.

These are *really* not urgent, so it is totally okay to respond after
the firefighting is over.

Sang-Heon Jeon (3):
  mm/slub: remove always-true check in calculate_sizes()
  mm/slub: use kmem_cache_alloc() in bootstrap()
  mm/slub: copy only the requested size in kvrealloc()

 mm/slub.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)


base-commit: 0b0985aeb9979c5fa5c3b872cecdf97ed4ed2b3e
-- 
2.53.0

