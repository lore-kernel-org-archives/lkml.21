Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233220;
	b=NZY5y63t7SI4OnmWX8KUIKIuQsijmFmQR36ULRdBlFotcMf6EwYyiJaSzdpwPM8aMlkV
	 Kg3UrLamY2V4UXHgqg12sg+/CTgQP1KG/3TqkekTu8OjvMO2s+Zbail5hnUXJuDooerI0
	 mAJ0Dy0XYZolzdkSEk3ACQxQ8vhxEsvJagoVRECuO8uQbUykGIa/G77hIWey0aPPU1E2y
	 7Ns6SAaY+rk8hXbG/FEZWmKAnCkNYkOvjCNzQ3oRdWr7nf3O6eUDjqT0Kg/Q6D085CrJK
	 0ZF/FgihxeHVTKp1hmqCfIorZUO3bj7vJZtVJAaylaoKgLxBOsn2kooNBJL2rvsnQBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233220;
	h=DMARC-Filter:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version:X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:
	 X-CM-SenderInfo;
	bh=329qGvVhMIqffuhOkcseNLis9jFTdXyD+pJmi3klSJY=;
	b=oz0e5hkGk56z+Tufermtdaf9ETZPaPa2vy5Bx7KpYp8+MRQtYUkVI1ZNtNMChlLZpSLZ
	 KEbWe38DzYEW9HEyQDoDr9yXajtLoGl1b11wEpmgOy3nD0Q+CFhyONO45/VzXsUHXM7Ug
	 +yIs1PEDqlJgitAtQOVTeCj3cX2iiLu0/1VOwnjS0M+plifBj7uQ0XYnbnUg1Zbe0xvZn
	 olsBK86LqDN2RBGP9v+EZeKLZARUcR7/+Jk6KRdHzFd3LRjUHv1EoKc8yTtqPrFJ8JonG
	 krNkN5t0NXdKhPwfrGWudnxL8uWI87Adkn1GffakNWA43KpnEwQaBqZZC15vVmHJW7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F7B2606A327;
	Mon, 14 Dec 2026 07:26:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F7B2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from edelgard.fodlan.icenowy.me (unknown [112.94.100.186])
	by APP-05 (Coremail) with SMTP id zQCowAAXsrc2mh9rAIE+Aw--.2202S2;
	Mon, 14 Dec 2026 15:26:47 +0800 (CST)
Message-ID: <c9a3671910a3bbb0be593a718e17bee96fd21271.camel@iscas.ac.cn>
Subject: Re: [PATCH 00/12] mailbox: th1520: add support for Zhihe A210
From: Icenowy Zheng <zhengxingda@iscas.ac.cn>
To: Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, Fu Wei	
 <wefu@redhat.com>, Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring	
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley	
 <conor+dt@kernel.org>, Michal Wilczynski <m.wilczynski@samsung.com>, Paul
 Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou
 <aou@eecs.berkeley.edu>,  Alexandre Ghiti	 <alex@ghiti.fr>, Han Gao
 <gaohan@iscas.ac.cn>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org
Date: Mon, 14 Dec 2026 15:26:46 +0800
In-Reply-To: <20261214-mailbox-th1520-add-a210-v1-0-248d1d2eb083@iscas.ac.cn>
References: <20261214-mailbox-th1520-add-a210-v1-0-248d1d2eb083@iscas.ac.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:zQCowAAXsrc2mh9rAIE+Aw--.2202S2
X-Coremail-Antispam: 1UD129KBjvJXoW7Kw18CFy7AF1xZr17CFykZrb_yoW8Kw15pa
	9xKr4fJFZ5JFy3WFn2qr1jvr4kXr95X3s8Jw13Kw17A3s8tF15J34fKa1F9r97Gr1SqF17
	A3ZY9rn5KwnIyaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvE14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26ryj6F1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j
	6r4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oV
	Cq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0
	I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r
	4UM4x0Y48IcVAKI48JM4x0x7Aq67IIx4CEVc8vx2IErcIFxwACI402YVCY1x02628vn2kI
	c2xKxwCY1x0262kKe7AKxVWUtVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbV
	WUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF
	67kF1VAFwI0_GFv_WrylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42
	IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF
	0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWI
	evJa73UjIFyTuYvjfUonmRUUUUU
X-CM-SenderInfo: x2kh0wp0lqwv3d6l2u1dvotugofq/

=E5=9C=A8 2026-12-14=E4=B8=80=E7=9A=84 14:31 +0800=EF=BC=8CIcenowy Zheng=E5=
=86=99=E9=81=93=EF=BC=9A
> Zhihe A210 uses the same mailbox IP with T-Head TH1520, but with
> a different mailbox number and different arrangement.

Clarify for some Sashiko comments:

A210 mailboxes also have 4 channels, the extra 2 channels can also be
connected with each other and properly communicate.

I will mention this in the next revision of this patchset.

Thanks,
Icenowy

>=20
> Add support for it to the mailbox-th1520 driver. Many things are
> de-hardcoded from this driver in this process, and support for protocols
> bypassing ACK interrupts is added for ARM SCMI support.
>=20
> I have communicated with Han Gao, and we agreed that this patchset would
> deprecate his driver at [1].
>=20
> The first binding patch is previously sent at [2]. Its commit message is
> changed to add a TH1520 user manual link.
>=20
> [1] https://patch.msgid.link/20261121-a210-scmi-v4-3-4a795a0a9fc9@iscas.a=
c.cn
> [2] https://patch.msgid.link/20261204-th1520-mbox-binding-other-mboxes-v1=
-1-4781f2658f52@iscas.ac.cn
>=20
> Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
> ---
> Icenowy Zheng (12):
>       dt-bindings: mailbox: th1520: add compatibles for other mboxes
>       dt-bindings: mailbox: th1520: add a cell for channel flags
>       dt-bindings: mailbox: th1520: add definitions for channel ACK poll =
flags
>       dt-bindings: mailbox: th1520: add compatibles for Zhihe A210 mailbo=
xes
>       mailbox: th1520: remove the hardcoded 0x4000 offset
>       mailbox: th1520: de-hardcode the current mailbox ID
>       mailbox: th1520: acquiring remote ACK polling info from flags
>       mailbox: th1520: add support for client-side ACK
>       mailbox: th1520: properly handle sending NULL message
>       mailbox: th1520: drop th1520_mbox_icu_cpu_id enum
>       mailbox: th1520: add support for Zhihe A210 AP mailbox
>       riscv: dts: thead: th1520: adapt new mailbox binding
>=20
>  .../bindings/mailbox/thead,th1520-mbox.yaml        |  19 ++-
>  arch/riscv/boot/dts/thead/th1520.dtsi              |   5 +-
>  drivers/mailbox/mailbox-th1520.c                   | 170 +++++++++++++--=
------
>  include/dt-bindings/mailbox/thead,th1520-mbox.h    |  17 +++
>  4 files changed, 144 insertions(+), 67 deletions(-)
> ---
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> change-id: 20261214-mailbox-th1520-add-a210-3982f4952b5b
>=20
> Best regards,
> -- =20
> Icenowy Zheng <zhengxingda@iscas.ac.cn>

