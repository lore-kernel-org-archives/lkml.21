Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798500051;
	b=HYff4DtkguSkwF8mUIvCpxqXPyTde5TzOpMGtFGzth1hy2qtz5fYJZUC2CHeJNKlawqC
	 H38DaJsb3In34OT/mASV+YHFs1vuw0yOyzW+sFwuFpFoc4Gf3thmcZY/6HC9xGWnHxHId
	 yFdDbn97m8/sGeusOOsiXpLnviAw/9YieK1BMBlUytlgOAUV9QhkG1hQWB2tuj9NIpyRN
	 HHC34Y4BHfUM9Xmqg44SEnVtvTx7CxGA3FOzLeydEQkgtxf+edloUuYgW16j4uFUZQc36
	 1CVcD9BsGt8/OrOfLO9hLlrlng+kji5dybR8HOeyaQNS0FqO6c6YW3qBWo311oq7a5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798500051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6NgghL0tbDX0Qhf/MHGGcH+GKgIFBR7Rg3LhJsMavEs=;
	b=nV5ePFcG24rvbnQu5lESVImFyyIycBjLkbJJceU7lSKc8O6gHJPcioZViQUwURwJjutm
	 Gr+SrwF5PbyQ3ifUbDu4aZ9NHYW+hQYJpBeLuiS3RhdhyLV2KVyaXnzAKXDKIDP17pGE5
	 wtoe8T6lEHqPLoc+UdCOKbYkqWCPug4gTVRK7x+WccQowmH8raYUYnYS0eyjdVzXok4ns
	 wPmb3kpFUscWNsJrljT+0+hX6PWexGrjiwrBnefulTIpMoJGlyzAXfdwnfF6N1mq+sV8X
	 0rFhDkJNMS7dPFGyeSW7QvGeh1XtxdzRckt8LN+ywfzBsPeIjrAymh8TawqRyHMMMew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NRdKVlut;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BE4D606A330
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 23:20:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BE4D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NRdKVlut
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38d387cb0a3so2082750eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 15:20:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798500050; x=1799104850; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6NgghL0tbDX0Qhf/MHGGcH+GKgIFBR7Rg3LhJsMavEs=;
        b=NRdKVlutQuZP+IjFS6o8va/rbrljM7biWHUeyloKtANQnOKgIPtoeg+nhUh+6FKa7O
         g/6+A36owxM7EBkI64MSASdjn8VB3BH1/LMeIrkx4jGrvdd/2mfnYH5vKhb0EFWfYkW+
         1EsfXAvdN1+9aGcHARA56kZzdZ8JFuhKe2F5KWV/idwnJYyfOdRgWG2NHeFn+0gOrDSf
         Bvr2Fx9VJEYHPm3NVAYmFXbEA9P9nMmitzjYDCV+m6LHNk5Cx0ZAT57Z0sk4ENMqn0Zo
         Bsu3pJRq0QjkIGfO/kesv1nxquRtr88Z4uMwqaJoPpa4mupFgluOMQUYbMffRbPwGsll
         ggMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798500050; x=1799104850;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6NgghL0tbDX0Qhf/MHGGcH+GKgIFBR7Rg3LhJsMavEs=;
        b=TXyUqlKqgGqyFJlvnqNqIUyhOKJBGdK2lEhMTrWDQ0va/f1BPl/Q74tGLegvlxpTO8
         vCQZXwp4H+PRtrn9HErO25sMBVZ1J29fzhdho0grK9w+wtgMAMs0yL7ZT3T7oso+m2ym
         QFtc/5T7IuiPIxqXNpnVL+BVUmYJ0LAdnTzEJBFzwo8nQ8pvdmsDMl8mwzfbfqQYH/8v
         s8j2tEs9DQPoFEUSsYP8TFlQZo8D78Jp3RSWxpKvILJxWn978Rfug5f6ZDN6xpwYZqkE
         HoObVMy81aRTr6yNx/0l/3OB2fL4AOQh6X14iJDHnrH3+aN5BAimXgez4Z9dBGiGOk5c
         iWmg==
X-Forwarded-Encrypted: i=1; AL+hErHXc13KJvlWN08kuMjfOukI4Nu+g0rs/CV0o4mUERn7AfVeE0NWQFHvepdtX/WPksduPj2VMF0OdZfeJzQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUiz3WmtjpHX2D2tvg0TDA0V0W4KPs26k9mxbIZ4iz2+GtEdX3
	pTCT0LdkMP8z1y9gynXD6iDWKlI9mhSLN/YHfcP2WWN0XajFpzt9iQvb
X-Gm-Gg: AZFdTZchU5zzb2j4l2jKfIoeqIy8tHWowQK6Dwi1IVhwJOYNfn+euscocuH3EgrW0qu
	GV1OlXisteLIXJTvNvzc8qhR8vo37dRdzsqLs6DKYA3Vh2lYPffADFJRYIizaQ5cEEd43r3BGRg
	CzcxzgCLqqPFqQXq3zSeeGtk4uasP4Z9R+QoI+77qwvshr0pQ5XJFTrHMJKCeu4/WnId1VzJix9
	sIwtYHHs+Vm0Flcvc0kJygdF//HJIB6Avnx5M0dqxgyVKqwrrdIOXvCXAKZFvCoBoLRyskYwgcb
	POs81qexn7kqAAS0yJgNQnfSrzrBtsXnMB8HsUZrJWLPKNemC49nBDb4NhCnp0pDSeyp3ZOwl4G
	7Eg9/Dt5OCqI9FHX0z4uR+Nva42hEpkYmMEe+rXYY3NtGn2PoA4tmEDrU1z+rr0dIoCYpYywQS8
	v2zuUGLyzArWDdkSgppfFSG0gAAeH0B7AYmfRSt6m1dEuaYaeURQmFqN4SUPLlDqOistrE+9HIg
	byFlmikYm9J1B93SLCuA7ewpKCt2X5Pr2bsiQZcCXbebIExuGsc66CHL2BsQvWMVnzLsRuyxMBE
	eZEtFREEb07fggmpsj1lkms//k5jF+wkvQ0Q+uG4Kyl0cGV9Z+WcAJzfArNdfrXt22bhGG7H
X-Received: by 2002:a05:7301:607:b0:36d:be15:2dd6 with SMTP id 5a478bee46e88-38b27a6d4e2mr35102645eec.11.1798500049753;
        Mon, 28 Dec 2026 15:20:49 -0800 (PST)
Received: from localhost.localdomain ([2804:29b8:508d:af45:7888:35d8:46dd:9c00])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c3397f5sm31124016eec.6.2026.12.28.15.20.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 15:20:49 -0800 (PST)
From: Lucas Adryell Ramalho <lucasadramalho@gmail.com>
To: efraimvander64@gmail.com,
	daniel.pereira@linux.dev,
	corbet@lwn.net
Cc: skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lucas Adryell Ramalho <lucasadramalho@gmail.com>
Subject: Re: [PATCH v3] docs: pt_BR: Translate admin-guide/cpu-load.rst
Date: Mon, 28 Dec 2026 20:19:06 -0300
Message-ID: <20261228231906.10891-1-lucasadramalho@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261225175743.50073-1-efraimvander64@gmail.com>
References: <20261225175743.50073-1-efraimvander64@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

Hi Efraim,=0D
=0D
I tested the patch on docs-next by building(using make htmldocs) the HTML=0D
documentation and running checkpatch. The translated page=0D
was generated successfully, and checkpatch reported no errors.=0D
=0D
I did not review the translation itself.=0D
=0D
Tested-by: Lucas Adryell Ramalho <lucasadramalho@gmail.com>=0D
=0D
Thanks,=0D
Lucas=0D
