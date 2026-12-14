Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271947;
	b=0aoeB4iqmj9C9AQgIPqFAsBuSKMe+dHW5FV6N96rS/J/0mc3475OQPZDPpS6lC02aUdp
	 UpfQfJ0A13Of5KGtff/Q4rHqQ55MaSdyMIuLev9RpKPOu7SspBPr/B3jiIz2TJKMFW9OS
	 rPPpjssV9OA4yi4e9KUsKCIRgZZjn7zul3uNI83dh1KVINeQgDaoob84k4u6OjJpllp8s
	 QVnuDzYZ3Jys9XYQ8pijjsqj5k36kClEIgNKkhyms7aouaG2Rv0u5T1Kw8BPVlc+8nXuF
	 KQ4zATGstl8JT3x54Erv01yZmjHaeMqMfNHxuTtbysbOKuPKvIoEbu6k6fhcIoKpLMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=lNjGRwa+oByClRjXNx6qG/ylgJcdqt2AAVz1oAHcJEs=;
	b=dZWngat5vySAl8PAXMk+3pv1Vhd+iFJaeuUG/AAKAHpVGbD9TdPXXvZNNlI36l1FGP5U
	 yJvwYHZa58xRvri24cvITcnPjQiIvpLeg7VsjNARXGV7rYnZqYgjZ9lflkidVEjr+QqF4
	 2dBcOHBc8USebcBH11nID5KXG1GiRbOnVC904uUzcqsvlrF86CtVxlFa2PB8T4Ra83M3g
	 dlcNyMDs0xaMeHCzhRU8sENYcO7mnnxVKw7WrwE6zINw4KkXJiVk4fXMuW8kGSvTsrMRJ
	 KUByzCotHzqigy5uX9N8gpNqQkVckoHnPnOc6YJrKHt8P0Migmx09DqFWzJio6VTJnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="p5nu6c/s";
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C61F4606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:12:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C61F4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=p5nu6c/s
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4f8281066c4so4665844b6e.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:12:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797271946; x=1797876746; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lNjGRwa+oByClRjXNx6qG/ylgJcdqt2AAVz1oAHcJEs=;
        b=p5nu6c/s7bfl/3yWnAFdMT0YkdIR5dq4SgvHxGOMJDVGd/6Soyrb241frPI9nSzVYZ
         zFPR0lmJ/sQTQOAWKAPMe0IRYzFh+pGzmiYSV6JEB/knMAdnso17Gsn1UOjXy+e3caDk
         tgXWkd1IeV6UWgBKuvsN6r9OdcJ8EAXOFkTSr+qH8ukR+z7Ym+gUhYY2RHSDotWRFJZp
         2ahVYSH5AYM1/e77bEGcuN1ZzNqnmYe9ADxGu+sRBol9KfhQHVqSqM+lnXGNha79Yct+
         hvkft194f7qnNM76DlX8ijG4QX7NPiuxZRGkI8w9+dWdGGYlz7LS7qsWauFiUzahzP7X
         J0/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797271946; x=1797876746;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lNjGRwa+oByClRjXNx6qG/ylgJcdqt2AAVz1oAHcJEs=;
        b=WlSzyAwGtREocAHIjxnk4yH3cYOsxrBTvujLm04Zha94IPG906qwXFWEx7NGnG4L70
         PNuPmVVBKTh3gbRy05A9rC1TJ3/BWoZ7Le3Ji4Q8eDDEtK1Tsd6fQAA6s1Fp+uFbM0uf
         Ych6UQsvmXtuLPFa918I6HnMP+kIoPAlafcT0oGkUPiiApoQASqi1DI6ddHpywNoNGz8
         DbwHd59fKo2k74Ga4WIkq6myrHz7F4wliwRNXCYd8MaN+GZDvzQawm71f2MRilVyu8G9
         oriWr2TxP5HVx/etfSS/OfeHf2Z7MOK/q4qTdMEufS0H3R7wH5c7UYF8tkikXv+SLGt7
         i3bQ==
X-Forwarded-Encrypted: i=1; AL+hErHsmGoUbvnxE7HCrkKoaT8962QIr3rFJjSk+8OPA7Syi0DtQaTGjvM6ALTlHSEL4nHUsQqJ7t5/ZbPVfRs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8jX1LLHzzAgUCzEzq3kuC43qYH3zwCXRBqFtKx3Q2o8vfTTBdP
	l9vFEb+HJ5ZjPgZtaBz4wsquNZRaBAAZXD4LG8wfrudgWcbUFPyLgQIEvuZC1lROswfLuFbRXxW
	79vdhJ1mi3g==
X-Received: from oaus7-n1.prod.google.com ([2002:a05:6870:4347:10b0:44a:e407:f031])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:15a9:b0:4f4:6421:5efe
 with SMTP id 5614622812f47-57fedcc2bc3mr8320071b6e.36.1797271945625; Mon, 14
 Dec 2026 10:12:25 -0800 (PST)
Date: Mon, 14 Dec 2026 10:12:19 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214181219.525367-1-irogers@google.com>
Subject: [PATCH iwl-net] ice: fix stack-use-after-scope of temp in ice_sched_add_nodes_to_layer()
From: Ian Rogers <irogers@google.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: llvm@lists.linux.dev, intel-wired-lan@lists.osuosl.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In ice_sched_add_nodes_to_layer(), `u32 temp` is declared inside the
`while (*num_nodes_added < num_nodes)` loop body, but its address is
stored in the outer-scope `first_teid_ptr` when advancing to a sibling
parent node:

    if (num_added)
        first_teid_ptr = &temp;

At the end of the loop iteration, `temp`'s lifetime ends, so on the
next iteration ice_sched_add_nodes_to_hw_layer() ->
ice_sched_add_elems() writes through `first_teid_ptr` to an out-of-scope
stack object, which is undefined behavior under C object lifetime rules.

Hoist `u32 temp;` out of the `while` loop so its lifetime covers all
iterations of the loop.

This issue was discovered by Clang's -Wlifetime-safety-use-after-scope
warning on an x86_64 allyesconfig build (audited with AI assistance).
Intel E800 hardware is not available, so it was validated in QEMU
(x86_64 + KASAN/UBSAN, with ice_sched.o built with
-fsanitize-address-use-after-scope) using a temporary KUnit harness
that mocks AQ add/query helpers to exercise the sibling-parent spill
path: disassembly confirmed `temp` was 0xf8-poisoned at loop-body exit
before the patch and stays live across all iterations after the patch,
with multi-parent node addition passing cleanly (no kernel selftests
cover this driver path).

Fixes: 7fb09a737536 ("ice: Modify recursive way of adding nodes")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Rogers <irogers@google.com>
---
Gemini helped audit the warning and draft the patch.

 drivers/net/ethernet/intel/ice/ice_sched.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_sched.c b/drivers/net/ethernet/intel/ice/ice_sched.c
index a5c7a4e1ceba..befca4e49377 100644
--- a/drivers/net/ethernet/intel/ice/ice_sched.c
+++ b/drivers/net/ethernet/intel/ice/ice_sched.c
@@ -1069,11 +1069,11 @@ ice_sched_add_nodes_to_layer(struct ice_port_info *pi,
 	u32 *first_teid_ptr = first_node_teid;
 	u16 new_num_nodes = num_nodes;
 	int status = 0;
+	u32 temp;
 
 	*num_nodes_added = 0;
 	while (*num_nodes_added < num_nodes) {
 		u16 max_child_nodes, num_added = 0;
-		u32 temp;
 
 		status = ice_sched_add_nodes_to_hw_layer(pi, tc_node, parent,
 							 layer,	new_num_nodes,
-- 
2.56.1.987.g2ec0ab4260-goog

