Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410681;
	b=vS4L5nAxODBtWt/hWjz5jpSsuDbw0U4qUgwL203UNfvSm/NkaFWP5r00f/SoPtcG+T/N
	 +/6A+Mc0o8CUibPV1KUVqsvLYQuqVIFFyaOTGJw3mgSqsRxEJ7FsLN84p6oqfUAvhln0w
	 xjWAukviMC6q9VO6F381qdo16xSCwDjM4fEfIcqa3a+zTgptFItCf8zoSZS8XiPFUZneI
	 743m1fQuGOflADhFCbPnM7eF6eIuHtSypQwp06RskNfZh2QSCNyF2yVI+mJU8P7qiFsY9
	 9gas7xm1wRzk2gNC5Ntbr/iJsknAOhaYZpVNioLOHdqdO2pGI1Ne5u0QXYQVYZsZBWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410681;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Developer-Signature:X-Developer-Key:X-Scanned-By;
	bh=YCpArBz3BYJyN8SzmPdyTZVz1bYp8/MS6EkL3lxXqqA=;
	b=ug2Tdg7+bsoRrWr4z45Go1z4cF30CNteQBoqgqa0pVnFA5Zldmc4yU2T1w0boyqqNPgS
	 3bl8QvTMrWeURgpnkSIgO0JEAd62t/WGgv6vGqobYyTdM86Y7ur4j1o4Z6nANDce7hos+
	 SnoU6Jk0KjcVOHFdDnaLim+YO1g6LUQTNGYTMnqM+RDvOpRf0UXI1rRfUxURlo1ZWBb2R
	 T/vYrMxd4KwAUEN7KIRsE2Gdk1PTGSiutfypx49EORSvLsl6gU3Hs4Ekm6D/XfVvYD9hW
	 Uuso2op/UEliJPTI1Z+lOUUnC8CmJOPsg/nVyRdVovIB1hSs0j2z3HyMfeHFY88NeBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Q93PiweW;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5AF2606A324
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:44:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5AF2606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Q93PiweW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797410679;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=YCpArBz3BYJyN8SzmPdyTZVz1bYp8/MS6EkL3lxXqqA=;
	b=Q93PiweWitwCg4OmRALskeVvoRgSypBNhqDnkE0g8iWujPNyrDLx1q7yby0lATK01dtifu
	KkkuADQfoGpfELP2UbwnemQhjKxsG4F2AgkDhA16wt+z8PM5NzssYbV1SZ4N0LRG8pG9hG
	Y3p9VpzkXlolNb0kVAJO7v8N3jui4qk=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-465-phglkrW_PWq7cDLCCPpjWw-1; Wed,
 16 Dec 2026 08:44:35 +0000
X-MC-Unique: phglkrW_PWq7cDLCCPpjWw-1
X-Mimecast-MFC-AGG-ID: phglkrW_PWq7cDLCCPpjWw_1797410672
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id BACD11956044;
	Wed, 16 Dec 2026 08:44:31 +0000 (UTC)
Received: from aesteve-thinkpadp1gen8.rmtes.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 8BE7E18004F5;
	Wed, 16 Dec 2026 08:44:25 +0000 (UTC)
From: Albert Esteve <aesteve@redhat.com>
Subject: [PATCH 0/7] rust: drm: add bridge abstractions
Date: Wed, 16 Dec 2026 09:44:18 +0100
Message-Id: <20261216-drm_bridge_bindings-v1-0-6d6239c260c0@redhat.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrBswkVrqVaRIxozpCEaZURHEu
 zdtl2/x/wlKwqTQFCcI7aw8pwx7K6B/+xTJcMgGV7raWvcwQaYOhUOkDjkFTlFNPRCWd4/Pynv
 I5SI08PG7tq+/dcOR+vW7guv6AKPglRx3AAAA
X-Change-ID: 20261127-drm_bridge_bindings-6feb05ab93aa
To: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Igor Korotin <igor.korotin@linux.dev>
Cc: rust-for-linux@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 Albert Esteve <aesteve@redhat.com>, mripard@kernel.org, 
 luca.ceresoli@bootlin.com
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797410662; l=2980;
 i=aesteve@redhat.com; s=20260827; h=from:subject:message-id;
 bh=svH4XYpsp0HFeAhD5bRaGzDL6SpbbRN2fQbXo6QdLyA=;
 b=Eg+74sfmYpB8s9yaMtFJtmsyRtrwJK49xfzkFDEfV6G2OMX964Gky/76X5pwdG31ta+ew3HW1
 uMOry7f9hadCjMIiokT/KVgDFOaZlrFZ+Jmfe2R6ox3nJZcQ2qChRJB
X-Developer-Key: i=aesteve@redhat.com; a=ed25519;
 pk=zI2RBeZgocwYm3AkJW4CtjoJnKoDZrfBl1xe5Ed6h+U=
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

Hi,

This series adds Rust abstractions for DRM bridges, both the consumer
side (attaching a registered bridge to an encoder chain, reading EDID
data, filling connector modes) and the producer side (registering a
bridge driver and its callbacks).

It replaces the panel abstractions series [1]: with every panel now
embedding a drm_bridge [2], drm_panel_bridge_add() and similar are
deprecated (see Documentation/gpu/todo.rst), so investing in a separate
Rust panel API is no longer worthwhile. Thus, the panel series is
dropped. Panel drivers that need a device-tree handle can use
bridge::Bridge::from_of_node() once this lands.

Rob Herring's comment in [1] was addressed in patch 1: Rust
treats struct device_node as opaque from the start, with no safe
public raw-pointer escape hatch.

Patch 6 derives drm_bridge->ops from the hooks a BridgeFuncs
implementation provides, so a bridge cannot advertise an operation
flag without implementing the corresponding hook. The mandatory
atomic state hooks are always wired to the C helpers, as
drm_bridge_attach() invokes them unconditionally through
drm_bridge_priv_state_funcs. The atomic callbacks do not expose the
struct drm_atomic_state parameter yet; bridges that need to inspect
the atomic commit state cannot be implemented until bridge state
support is added.

Every commit compiles standalone and the KUnit suite in patch 7 runs
green under tools/testing/kunit/kunit.py.

LLM agents were used for reviews and helped in planning and testing,
but a big part of the coding was first written manually, based on prior
panel series.

[1] https://lore.kernel.org/all/20260817-drm_panel_bindings-v1-0-1f974508a31c@redhat.com/
[2] https://lore.kernel.org/all/20260916-drm-bridge-every-panel-v3-0-83afb4f1a707@bootlin.com/

Signed-off-by: Albert Esteve <aesteve@redhat.com>
---
Albert Esteve (7):
      rust: of: add Node type
      rust: drm: add connector abstraction
      rust: drm: add encoder abstraction
      rust: drm: add EDID abstraction
      rust: drm: add bridge consumer abstractions
      rust: drm: add bridge producer abstractions
      rust: drm: add KUnit tests for bridge

 rust/bindings/bindings_helper.h |    5 +
 rust/helpers/device.c           |    5 +
 rust/helpers/drm.c              |    8 +
 rust/helpers/of.c               |   10 +
 rust/kernel/Kconfig.test        |   10 +
 rust/kernel/drm/bridge.rs       | 1264 +++++++++++++++++++++++++++++++++++++++
 rust/kernel/drm/connector.rs    |  149 +++++
 rust/kernel/drm/edid.rs         |  107 ++++
 rust/kernel/drm/encoder.rs      |   33 +
 rust/kernel/drm/mod.rs          |    4 +
 rust/kernel/i2c.rs              |    2 +-
 rust/kernel/of.rs               |   60 ++
 12 files changed, 1656 insertions(+), 1 deletion(-)
---
base-commit: d74658b96e25068f71203c4be3d2c2c827f8b10c
change-id: 20261127-drm_bridge_bindings-6feb05ab93aa

Best regards,
--  
Albert Esteve <aesteve@redhat.com>

