Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260300;
	b=kp5Zlv1rlo6+MkX18/pk7H6hUscn/M/Ypp2tWd25b8ggRuH0HmVjZjHy8ofLTQmt82JV
	 c72POGnnabLR4KR7Kf7VeLJ0Oej9knhfKhKljP470w3w5hH922iZ6L04pwDybCxhoIsqo
	 jQUA8WdVLdHQZp3TajmqCkdT5bQU5eAmZWNcrKwOL//h9wMDX/KsEW5BCKcG2nLx5KsjG
	 GMHSt6z4aiV9lAgSRdFL76YX3YcI6bwcydWXajaXnA0h0b0CIxB66ofXb/f9kaG+9t+1L
	 qJdkO+tAORhRBH8uhD2MOnJ/384wSoCMnH9obGNugBPHQj5JIL1Ni+joTcmNQfdHIIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=gx30Q6pudhCUqQd8jgGRAUgPSis4DQV0TydKlXI5x3c=;
	b=f3SNLkyyKVXko71u3HjhQskAFcs/+FnSUzy1WZq6CEi7hmq0CB1mH6xOnxzrowQu/kCb
	 EUsZN9PhukgbwEDvGZFOhbemfCSow8XPUyU81iB/nhtpcmiTdVo37jLUmHbbjtgSxjtnJ
	 sBZ7o2SNZFiQBioiPie2A3Satoia7r3dydZfzvH2xh2WcZyMUB1O6EMF7cyLhkqJKsgUe
	 KGyN176aJwNsO8vSJYjkI2AXn8kCqPs8c3icia/JivoTv447LLAC+E8P6HU7jwc3Sx6AT
	 llgDk8fEuKR71TnFAeeIJCl9Pkhpq1Xs4y2XZjVnuaJQsnXJcsvkCiBcNZmWvM7bsNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="X/H/tjHr";
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9B10606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:58:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9B10606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X/H/tjHr
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f14dd53363so12210945ad.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:58:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797260299; x=1797865099; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gx30Q6pudhCUqQd8jgGRAUgPSis4DQV0TydKlXI5x3c=;
        b=X/H/tjHroE9G4kN7gbCGLjAK5dz/LlK2VzLSYXSONmgP1yYXtayWliAvN3Of2/ZmTq
         wbCbVqC4zUcmOqxi2u1benmIfcHcLacc8kXzaIFx5o/v6t1B7T4xpD+DVkG3FLh42Ybv
         Ann6PdY9IhJpU0n1VQZB8pr2+hp2NZgKbJBKobxmk9uWvp/rc/2EBqRELlBwTuep85ux
         UMvM9z3NiURRJGvz/88CzlfQTObsNmdLJig9RsW8XgysxUbLgNQWmfARfwglUrmzdROV
         kwwc9jFN5H4X5wyNTfTgVWL2NPLULAzz//PQosWufJ4qPxGWVwSEegNuy4BpoBapvPIQ
         poqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260299; x=1797865099;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gx30Q6pudhCUqQd8jgGRAUgPSis4DQV0TydKlXI5x3c=;
        b=A+iYdCXOShGMqbjKSCq+5lEQ81vOKqj1Rpplc5mewClbBqlznRRdIprFZt1oIiGgGN
         /wKylBu+6POn6xckLCkk4h78Ybf/nS6l6Ne1trGsBYPHTy1Iz2OJ9luANNdAvapI9XMP
         z05GXQCMWcQ+GdO3KUZauXIH60ZnXwDQUA4z4ZmvpNCoTotTUtYJQ+qGd0fMXazgBvet
         eVjIAEQhlfX+VnbMShew6+nyiKsZcL6yn6JFJygSxlxtGd686BRMfUek+2GaGxEk8Hgf
         9xHh54rJOyVKkbfdQOsk2L7CHvW4/W+NAOtLbFzgEl3/t6zaVEBts2OGIuxqOPtK/M1A
         CYYA==
X-Forwarded-Encrypted: i=1; AL+hErGfS6YvkaoWh1kKG6GTEHcETWLKEUdFiu6rG2DswGZRKaHMz9RX3l1x2tgAc4vCTi/8eoRgwJY66zia55U=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1g3gVeE+q/4zEaojbyDNji5I8WAH/nqmIj5iYJL8/ViL6Lb/9
	GfKJE6jkW7nVxTD7gdLF2ESfC1FV2aJ6Bcp+AHzp500p47+wGrrQfnY=
X-Gm-Gg: AZFdTZfDDdNaa8hKkuLh7tvogQUmUlfBGaRn41xHw9Ob8IjrbES4CZeSGUSLlfpmo8R
	47OU6AvVDRpX7ptiM7PHqOvQirOQH5CgWcXXrJX7TbzMIkHQ3qbPmucf49JS7jnLKX+4Sp+Vd7s
	NaqwEUK+eJPgHigqmgJMZqww8x9a6Rt7hV644gBmNzoPgldZU/Lp95vKKENAsBx5KD/b5aWuegW
	64+WUsOte74gcX02kfR6YWDQmz3Kd4qxpc2XbA7LsJSieZ7kEu6MrSkhaZiFDzJ3t0QWoHY2fuy
	GmH4AU0VhMxei3iP3EaTuJm+55DNkuFH/OKdcA9/XZ3WargGvjV2ySAiWwxro9ROVRoQpoPmAzG
	LsE2/ZdcK2aovPnO0cTf2oxICyRptnvXZC/+zooWqHz1iGhdQ3tAnQQjneDmEe0OXPViNdddC0u
	MTTthEAtCl6nMIVSoMsePUccUd4D9+q2DAxvWDKeYutROi8FJn4YdE9tDyMi9zux6Wt/ZilgUHl
	pMR/1i+knc2ZhxoaNpsAd23rcsRkP9Wu6tKfn7WzEmCJ1HR7oofLyToJiUJizfaGRAtSWbfdBI7
	yIuYeNy0jw9XJ0yFUF671Xk=
X-Received: by 2002:a17:903:1103:b0:2f0:4ebf:84e5 with SMTP id d9443c01a7336-2f4a92dadb5mr55653625ad.45.1797260298790;
        Mon, 14 Dec 2026 06:58:18 -0800 (PST)
Received: from localhost ([2a09:bac1:36a0:108::ca:1ef])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b2d61401sm48565535ad.3.2026.12.14.06.58.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:58:18 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: Murali Krishna <muralikrishna2444b@gmail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v6] selftests: net: add tests for the QRTR socket family
Date: Mon, 14 Dec 2026 20:27:37 +0530
Message-ID: <20261214145758.46713-1-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179725916162.3136.2291633406072185535@kernel.org>
References: <20261210114029.32352-1-muralikrishna2444b@gmail.com> <179725916162.3136.2291633406072185535@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Dec 14, 2026 at 02:39:21PM +0000, netdev-bot+sashiko@kernel.org wrote:
> - [Medium] Running the new qrtr_endpoint selftest on a board with an IPA
>   modem resets IPA's record of the modem's QMI state, and the patch puts…

This depends on the ipa_qmi.c fix [1]; please apply it after that.

[1] https://lore.kernel.org/r/20261209095540.13069-1-muralikrishna2444b@gmail.com
