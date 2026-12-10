Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.105.49.208
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908377;
	b=iUDCZQVXNbBYItpaAXrJqZiTWbNVZ/mW8i5DJlb/g3FVqQK4NbyPz1GxudBJ03gS/aD1
	 MBAhOEAerwtw2MMSVpBsqCi1Cn1aWPv0eeK32QCNdJZ3dqCI7avRbivU77DDWBTNZEiES
	 agu9kUg9983O7puUHbQJzU890l3mCS3ofAbA6230JtLgo/tbudB64MJPVEqzVM/j0h7C2
	 LJ+2kaaNNqhxFYwopSyzd+BJUFxPsqw08WJAg5TSDKl97IBJM+EME/cR5qiJc5Ztxa0CH
	 ekSPMe71LM8vv8GAzfyaplpnmNItgt70RR261tBPLCtJP6ebuupLg/FvlUWo+TY1SJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908377;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=72ntpeRkfGSz6CD0z4vOOKEknNGnzT7peRePcHheZZw=;
	b=ctxK+PlYpbP/MH73g2PGbhuYNy6lB93k6oYgZEjgF4Ce+2n7f0ZYIy8ILsejlyeL3PX2
	 ak4o+6LAFZbuE+jFNN96q/JxatQ7O6IljP0m7vyoriz+Sb9TVDvkRsq4Lws3yJieUpZcT
	 DUuJ1qse2g/EoienYmYOmay8Nj06tLqLyytV865/h4nk7VrJuY+55JIbGOP2L+DgIY+27
	 3NCgJQIpewHlO4VobI1vD/VuSqGpFUvIZDcYjQzye5gm+INh3QI8X3J7Q18s2PJem4aMa
	 Ul6Qe6IlsD1GuCR4qAVw7CkMzpX1zxILMYw8w3n/EcpSlWNqZXis7oB7QFqp5yVNncA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=3mdeb.com;
	spf=pass smtp.mailfrom=3mdeb.com;
	dkim=pass header.d=3mdeb.com header.i=@3mdeb.com header.a=rsa-sha256 header.s=ovhmo3617313-selector1 header.b=e1OhVSFp;
	arc=none smtp.remote-ip=46.105.49.208
Received: from 20.mo581.mail-out.ovh.net (20.mo581.mail-out.ovh.net [46.105.49.208])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96BAC606A327
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:12:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96BAC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=3mdeb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=3mdeb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=3mdeb.com header.i=@3mdeb.com header.a=rsa-sha256 header.s=ovhmo3617313-selector1 header.b=e1OhVSFp
Received: from director1.ghost.mail-out.ovh.net (unknown [10.109.231.96])
	by mo581.mail-out.ovh.net (Postfix) with ESMTP id 4jlY6G4lkpz60Yd
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:12:54 +0000 (UTC)
Received: from ghost-submission-7ccd8bbbb6-7rw2q (unknown [10.110.0.72])
	by director1.ghost.mail-out.ovh.net (Postfix) with ESMTPS id E9DA5C0F73;
	Thu, 10 Dec 2026 13:12:53 +0000 (UTC)
Received: from 3mdeb.com ([37.59.142.96])
	by ghost-submission-7ccd8bbbb6-7rw2q with ESMTPSA
	id PbVOH1WlGms7qS4AFy+lRQ
	(envelope-from <filip.golas@3mdeb.com>); Thu, 10 Dec 2026 13:12:53 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-96R00135c49f3d-ac0d-44af-87c3-4645e30a5ceb,
                    AD663B9FAB5E71DF863D96EEC03FBF91451632FD) smtp.auth=filip.golas@3mdeb.com
X-OVh-ClientIp:213.192.77.249
From: =?UTF-8?q?Filip=20Go=C5=82a=C5=9B?= <filip.golas@3mdeb.com>
To: ilpo.jarvinen@linux.intel.com
Cc: filip.golas@3mdeb.com,
	hansg@kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux@roeck-us.net,
	michal.kopec@3mdeb.com,
	platform-driver-x86@vger.kernel.org
Subject: Re: [PATCH v5 3/3] platform/x86: dasharo-acpi: Add EC fan curve support
Date: Thu, 10 Dec 2026 14:11:44 +0100
Message-ID: <20261210131144.1885392-1-filip.golas@3mdeb.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-253442@kernel.org>
References: <sashiko-outbox-253442@kernel.org>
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
x-ovh-tracer-id: 11913709866463260422
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: dmFkZTGlzxAVDW4H7zDC7uFDwTFcZcA7pv1BGW0kWjjOq1DEfPSZMaBEXhyOzHDMbPH/z+KsUXzZEfaMoHqEiHx3ybl41HWgBnfvcagxtX4xVCpxa0FZ5fu3tmE77myr+HJjVV0IVe1cShVdokxD8oqcZGDPw2VA6XkClULt1vJqLdjXTuI25fScVLHHgpd0Ryta6E8gupCZaa2zT+pB3eCPvX4GsHsYZgh7MS0zRhACcT0aPCJ7mZtmxcA39C5ZJ24igszlDFr5w/f/bN8G3Kskq1tGSfE7yH0HOYeoBY2sbGc4uXNvzLNa2ZVFoDyqVThMz+kiiAGTRXViCSKUlsVeqQYXt9l1nqpqFVTaIY1i2L7L9nRY0hGqFcylI4rvkxDtmuuhX7CJ1N3Lq/jAe7T7eB2nimhklOD65TZ1HJcp47jSe1w6+M2/q3/Zad6Zv2DNNIRRXbwW7+YXmRdJ7XcmtBKE0Scp8hSY4R+YmFcrBVxnP/Ieo8gKS6mwdflcrjmNB+UVI+GAvxndgd3oZ7QkweVjdGXmJLlQ9OXmD3Qjb3JCDuPSrw5LlQgjH0E5cBxXmOP8t7SeB0V8PA4gfh4mxKVFRaCO+7t04ZS/tTidL64f+m4HRqyiDMkZNjNqP2QnUEwT2Fa1DnE9HiNROqk/7wXWe9rWFlMZeOXXEqy/ODZYmQ
DKIM-Signature: a=rsa-sha256; bh=72ntpeRkfGSz6CD0z4vOOKEknNGnzT7peRePcHheZZw=;
 c=relaxed/relaxed; d=3mdeb.com; h=From; s=ovhmo3617313-selector1;
 t=1796908374; v=1;
 b=e1OhVSFpY8EbtYK0G2qCQvSDaClw2MR8bFcnlSBvxsTZsXdtoCbODLV3mUOKirpcvRUXF/tO
 nXCGsbKuBt5EIFJ8PxAq3CMrvjwtB9CDp9I6HO7shom0ks0sa4uDNbANkgTQUAvcUa+vi+efv/g
 liDaZDcDxS8SSxCTgUHgXVE+6BbUeSJHYjwH0aOGTxhc0vVqnl2IafU8lk+Vac4GGpJ1U4oW658
 CLsYDiFA1Ig1DMoFBhl18VG6CKOzx4sBWicuw0duohjtc2VgitPP4bi2tv9p5vBx9FCZjfBFrWc
 K9/CH5kqKq6RrbTE7ih6me3yZtmddiG3llZ9N57/hLrqg==

> Does dasharo_curve_point_store() leave a rejected or uncommitted point
> staged in firmware when CFCV fails?

No. When a commit is rejected by the EC it restores the applied curve.

https://github.com/Dasharo/ec/blob/8db1cba8bbeedcdd9583082811a1013695af20b7/src/board/system76/common/fan.c#L94

> Can dasharo_shutdown() race with a concurrent sysfs fan-curve update
> because it calls SFCS without holding hwmon_lock?

Yes. SFCS saves only the curve the EC has already accepted, so it cannot
store an incomplete one, but a write racing with shutdown can miss the
save. I added hwmon_lock to dasharo_shutdown() in v6.
Link to v6: https://lore.kernel.org/all/20261210131035.1884261-1-filip.golas@3mdeb.com/
