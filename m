Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797906376;
	b=hJfrKjbDF8/Z0yRDR//5aOlR7qTU9sgzRjX0Rv6hFPeWXTYmxRDuP2X0OtL5mtCtr/uc
	 idNXtmwgZ3NUOqgz4bVTcEmBfxOu7ibXTp/g4fBeQuKUy1Gf6+G7pcQ/NYPL1WSDbbz32
	 4Md8JifLQPVrROPP6vCyGDgcnsSW7qKxJzIIi8OVkQN6REK5kS99oTVpCZitGXAM+fj9S
	 Of+56v7oCPVVTnfR3GGbhQZ47ws1x6N7xDc5YOW8LD/kUa6hzL4RwE1YjmwpydZbUNYvs
	 l7m08FYiOoqWnfefZmkDJc6BjThYKDRr4b5Dl9an1KX+2/fNw2qimLkX5dmju/EF06g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797906376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=Os6jo43sIwTlUW/W7tj2KrrYJRPmU3y2bd1EKe3GGvw=;
	b=05tZfESwcqUhvBJBLw08tNB/1qmlihYrB36SQ1NoYLYjl9k6GjPqtIdG0FPo1EITcIXQ
	 tBbX2IjTKIw+EBZyTP5vvOe6fVaN9gGDCqcTjYelufLzSJE6xOOxliYUt9OYaFbTaiQH6
	 cu2rvJWlitIT2n6cnabAFd2RSpEfzs2W8vJ64K3tLTFAFVElDwMz6BVOZ+EWfFPq1b0Ux
	 KI2deJnexAIf3D7eclR9sZ4wCGpA7ommjhM19+D+bCuofTwePTpE1jJkr5jQb9JM8Jgd0
	 FaRmd2irl5DhityG5kJOu9wHkl2+vqB5RL1WPPy0Jz0WL+B/lwrugd547FoN3q6YZSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ydaERKRy;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECDB9606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:26:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECDB9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ydaERKRy
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a9e34b244so23694eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:26:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797906375; x=1798511175; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Os6jo43sIwTlUW/W7tj2KrrYJRPmU3y2bd1EKe3GGvw=;
        b=ydaERKRyfab0O7dLGfx7fc/cTSJAoADHz5+lTp9hWemQxWOi2dEEIc0sYn0oAqVx1r
         t9gwmOMcITC9h/XuPW2pry6U3UU7XzBBHjRcJO5Nabl6mVJLKtbvD3nJQVraZzKWHtUI
         TuxtYG8TIwNWrUa1Qh31vzmYKeUMx+MR5+9loHT9Mq6MLujNmdlqSZtYK/GnThOdvq4g
         SR4w0Kn/c8KL+98/ZjdyTwpMshxO2uRMvSn9FMUsS661ay1iXsq2SDgzRJmthBFu/lCx
         mKiOC2NYtIqTLsohPL071NsK4+HciM5WJtY5DKwP5/ZHnJLkyyX/GedkiJcdNKfNKPQ9
         e5Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797906375; x=1798511175;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Os6jo43sIwTlUW/W7tj2KrrYJRPmU3y2bd1EKe3GGvw=;
        b=U/QuwfSHjLJ5w+SYU6tyBWJzovxeGcbdbFwQa/FNsmmjAJN9dnR0QKosh833zq8cQZ
         GYeGm6ZRpckOG1k5apSXzKeUvKW7afQJ17Xhr2xolWA2PmKrzYtQK5H3AiyJKvzP/OwU
         FmEsJTjlJMgqWPPOpGJOaQkvPICvgGHC6xVFafQH9BPXr+UzM/bVhwKlBBYd3pv6R2go
         Q0snzOrhMeCdEWIGl0I71urkrRhOsqU77GDV3Ob++0r3LgYV/e1tIqeU8ZepGiZO2Bz5
         FJBdzZPNHdl/GelyAMfz3cC5vt6ZWZnnwRLoA5ocFsy5u1TplBK58BFkDWN7bYaT0LiR
         mf7Q==
X-Forwarded-Encrypted: i=1; AL+hErEZqHYMcg0sWVFToQ4RT/xkMW6x3lMczm27DoZU6i0tWQuQVZRi6II9eIWSWyjqmXIN74BKAsl0v7uvXB0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSzqkJHHwn1xVe8UM40VMUFoys0L//BioUrvo2nvoyZKR+g8P/
	+ASHVeXgqu96p/TOr7Wu8S5Liyhny2GKhRtbayAm9yBG4HCg4PwKZPdW
X-Gm-Gg: AZFdTZe046f1NmCSg11hFOxvug1nHY6tl5w45+IbI/Cn3ba6ZfbomxhE+EhEr8SfZxV
	BnUXfIkIr/KhdbLzfrBpuTNh2+CKYU3RCOt+j1LrrwiMk+TAF2d3deDTJRzAY1XV3xKABF0mps+
	aFbrQ7yOt4ATcvitU0uAVNiSQqyHBfliGLuSCp45vffjYRZJDPHdfs1hrlS0b4NQVhIi3NA9ft8
	bFpolrklVa0Jwt7MXmNTUYEF0IbXAkV9Ifst8QU6TJdk+uixFFDkTt7CxbIkUw9emk4gj0q0vpQ
	o1NuK8b8DaKrMona1nfl7Uxq/Rfr6r2Q9THMBrkXtPc4nMHEYN6VqPDZlQr9vw9j0ksrGBW/0Hs
	TM3yiv6BNkoa9KKG0j0J4Sl3pSXG/L3THAs23ERKrAQl0XhbR61a5r+r/s6q4Xjdf97zrdVIJdO
	r4g1XMprDyUvDZSCltofPXzscSyddJWrB/5H4kwjahbmiTXxZCIZkGwY+daDOPD0Juj3GryO4y3
	u17PWBaITkx68STcVDHfpsfL7CXxF9JG7K2uLAd5b31q2LriNmDeoOG/mdMk0G8X0m7iXK1V2tG
	Z5q/7wbkjZS0SxqCQby5MGig37dfpGwM
X-Received: by 2002:a05:7300:434b:b0:38a:7b8c:f0ca with SMTP id 5a478bee46e88-38b277ec1d9mr966489eec.1.1797906375015;
        Mon, 21 Dec 2026 18:26:15 -0800 (PST)
Received: from localhost.localdomain ([2602:f656:3::4d1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337c55sm28916438eec.10.2026.12.21.18.26.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 18:26:14 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Min Ma <mamin506@gmail.com>, Lizhi Hou <lizhi.hou@amd.com>
Cc: Oded Gabbay <ogabbay@kernel.org>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] accel/amdxdna: validate element_size in
 amdxdna_drm_get_bo_usage()
Date: Tue, 22 Dec 2026 10:26:13 +0800
Message-ID: <179790637350.778303.16939570609777305900@gmail.com>
In-Reply-To: <20261212065048.366739-1-wirsbf@gmail.com>
References: <20261212065048.366739-1-wirsbf@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Min, Lizhi, Oded,

Gentle ping on this patch. Please let me know if any changes or
further feedback are needed.

Thanks,
Li Sheng
