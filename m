Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797267474;
	b=A307cegiYMbCdnByoNl8Ii7fes9YS+atp4ITv9STuBW7IhQqWOO1OGNkgRur3sgQteTT
	 lIRH+NC7gLT+vvvp7MlIgtyjP+B4iSX6qInDEThhyM8SH248r7hdlSpZ+AT5SFR4lXA8+
	 Z3FZCY3oVq98Gx9AyKGCu+5RksMerz1xyEd8sEdPegmhQkibdr+5lYi6P+FOEOT4HTo2b
	 /RBCZk90umXg53F5WzpRwoY44Jis21QPETIseh+csSF0jDz2uk7PyNI8i53WN9tfMf/qy
	 /qqVNFFMIcTuNHvLvtZ4DYEmHMvbGmTLNAQdCvGkE8O2c7sQ90GPjVY5248US7rFcZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267474;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=7A+F69l0I/JOe2JxLlmUjADU2jZASG1SorD4R3YDo18=;
	b=e7qC8eK9rLWG0aIYbeoAA6mbygjSr8gsMsrjp9VwcWm6hOKzasOuw7GWkYUvN3VBK3ag
	 z7eDKeFH4nGIE919DXPAiztytYb6cBCj+D+tKl7YkwMfs5ir4zMb01mQYFgfy3i4oCeqJ
	 8EHUYXaOWUXJxCGVdrJmplxOnvwlYYqCWoJ4tESkYagOSP8Sg7YbC4BcpKgOwQTQVdG+t
	 iIEL2beRt9K220Tz0NBUvt3ikWYlCE1lJ9e3SpSnbBGjmdjQhUn0+nNTaeFchl/AwkYLb
	 5khhPQfO2R8sN0E4c6L0PiS8AYtbaOi6FjR6v/W6dDRuBuajVwE0G03Ujy91knaiGbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="iA2+/a9d";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 739D4606A327;
	Mon, 14 Dec 2026 16:57:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iA2+/a9d
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797267474;
	b=0wnlw4g6z/N1uy5oP46ucp+e96fuI0INEDO6F1QVd4gW2Hr6MURTq43i+cV2Dp5KgALl
	 wTAm0lMSuKllYc1qOSioe92V+Z24JCoByPO8ALvQSdlUA/HggKH1EvmDgBeaDTs6snRT5
	 zuJnIA6a/l/rGnPROmj1XDchRY8D2zT+6aEU5ALka8Gx/SmguVagQoDdqP75yZJW2vexQ
	 kyRQR+i9QZZJaqxWF1nN+BsOukD8fCPYjpBqxJfUsWMupiY5BztkCUNTzOFbISUpNwIt+
	 wlbIM96i5Q789H08hIbgvCIHnXt0dkmYW9xipgY58qyjOlTbrSW6Ky+cdGbE43r7Pkw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797267474;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=7A+F69l0I/JOe2JxLlmUjADU2jZASG1SorD4R3YDo18=;
	b=dDSv0XquuZ1wQqTAIzUTA0jCcf+FYVmx6hIFOqC1w/EWnvJRnO3rvdlXj0vbl9EltvN6
	 eZmkBhlYhwMTTAR+lWowh8bw9HiXULceg+eJwyO2LlyT8wgFuxZHVnjiXQB/seo0bgg0C
	 jVw9P/VDcCmqSiaRL/j3GvWC9tDk5SoYv1mCEWVsoOEooOYjMZwtR5jJvWBQmqXkXpJTm
	 s6lFj83kAPytM3fpVKSbDeE7eHsJQzRncYkpWJiqSyAlcXWQl6SCUUkpbbbZl70j3l1Ae
	 m6tYJsPmT9z+EG79vVUh9ntVjASkfXjWD3vk3DizIv7PI4nNkCzn067Zgy5GmnbSdBQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3DB231F01564;
	Mon, 14 Dec 2026 16:57:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267474;
	bh=7A+F69l0I/JOe2JxLlmUjADU2jZASG1SorD4R3YDo18=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=iA2+/a9dT3FcEAxB+Fo0FoW/elKmi3AzP3l1Q2lVJshQU/Fb7/Ni3qfUAFP+oqhGG
	 OUaHey1zuCnZSIuwTjKQLNRlbZFgt9aogipsPSOLrraXldH/tlIugWXdfuOXiK18Yu
	 Gj9dEzJkItqZ070x3PIVBf0Q7W4rOSNzf3qlCvbD+12yVoAVaX6AoSgi6tdn9J3NUf
	 cG2N+13gNqQL0A74HEnhOT+5BHH1de/PJnRgFSRs3z6wCx8XvJW1+z6pcLJawYANpo
	 JYbsaVMJa5y5k/HXjKsAyudcKjeo+rgsr+DGbUNxFsUeRBcN8QmFAm0Ar+2hj6MYOW
	 mu5V86AXTvmOg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C4C4053C6D;
	Mon, 14 Dec 2026 16:57:52 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Subject: [PATCH mt76 0/4] wifi: mt76: LED, page pool and USB reset fixes
Date: Mon, 14 Dec 2026 11:57:51 -0500
Message-Id: <20261214-b4-disp-5716648d-v1-0-1a1f97cb997e@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMwQ6CMBAFf4W8s5vYUhf0V4yHQlddE5F00ZAQ/
 p2qx5lkZoFJVjGcqgVZPmr6Ggq4XYX+HoebkKbC8HvPzrtAXaCkNtKhccyhTSRHDlFaqevIKNm
 Y5arzb3nGc2oYl7+1d/eQfvresK4bTNKYtXoAAAA=
X-Change-ID: 20261214-b4-disp-5716648d-e964ae8e33a6
To: Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Felix Fietkau <nbd@nbd.name>
Cc: linux-arm-kernel@lists.infradead.org, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 linux-kernel@vger.kernel.org, Rosen Penev <rosenp@gmail.com>, 
 linux-mediatek@lists.infradead.org, linux-wireless@vger.kernel.org, 
 Shayne Chen <shayne.chen@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Sean Wang <sean.wang@mediatek.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797267471; l=4076;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=C68qKcQEEOBUrf4WrsKt20fU0eZP6Ew3HBSFUT7jG8A=;
 b=2eNpBb5Gr+cNuLVTL/9hwE6r5pIeyeSVim6cqhjr1TyIViTzDrF2z6YBUcBXg4uUfce22g5Rm
 q07SiDwpojnAIbgP8gm31AO4nkLO0QhKoDd2/rcCafUK7fy1M8V3xDZ
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me

Four fixes on the mt76 tree (b46b0a6506b6). They came out of reviewing
and testing the USB RX series [1] and the USB teardown series [2]:

  1/4  when ieee80211_register_hw() fails, the LED class device is
       freed while it is still registered
  2/4  a USB RX queue's page pool leaks when the entry array cannot be
       allocated
  3/4  mt792x USB: a device reset queued during a system sleep can be
       lost, and then the device does not come back
  4/4  on a hung USB bus, MCU commands are still sent, each can wait
       3 s for an answer, and the init work goes through all its tries

1/4 and 2/4 stand alone. 4/4 should go in only after 3/4. With 4/4,
the resume callback returns at once on a hung bus. The reset that the
callback queued then gets the device lock and unbinds the driver while
the system is still resuming. With 3/4, that reset waits for the end
of the sleep.

For mt76x2u and mt76x0u, the tree keeps a reset out of the resume in
another way: a failed resume sets needs_binding, and their control
request timeout handler queues no reset while the resume callback runs
("wifi: mt76: mt76x2u, mt76x0u: rebind the driver when resume fails").
3/4 keeps the USB device reset that mt792x uses and makes it wait for
the end of the sleep.

Tested on mt76 0519add28b3a, with a software model of the MT7921U
(raw_gadget on dummy_hcd) under KASAN. Each patch was run alone, and
the four were run together, stacked with the two RX follow-ups ("wifi:
mt76: usb: two fixes on top of the RX series"). For each patch, a test
build that undoes or narrows the fix with one edit was also run, to
see the test fail. The allocation failures in 1/4 and 2/4 come from
failslab with its stack filter. For the system sleep tests, the VM is
suspended with pm_test set to "devices". A modified copy of dummy_hcd
keeps the port connected through the sleep, the model's process is not
frozen, and the model stops answering at a chosen point. Each patch's
notes, below its --- line, give the before and after results. With
every mt76 driver built as a module (139 objects, x86_64), the mt76
directory compiles with W=1 and passes sparse (C=2) without a warning,
before and after the series.

The tests ran before the mt76 tree moved to b46b0a6506b6. The four
patches are rebased on it with no change. The main cases in the four
notes were run again there: the LED after a failed
ieee80211_register_hw(), the allocation sweep, the three system sleep
cases and the two hung-bus cases. "After" in these runs is the four
stacked with the two RX follow-ups and with "wifi: mt76: usb: keep MCU
queue frames off the main RX list"; no patch was run alone there. The
results are the same. The W=1 and sparse check was run again there on
that stack, also without a warning.

Not tested: a real adapter under these failures. mt7921u sets no LED
callback, so 1/4 was run with a test-only one set in mt7921u_probe();
the drivers that do register an LED were checked by reading only. For
3/4 and 4/4, mt7925u shares the code and was checked by reading only.

[1] https://lore.kernel.org/all/20261213-b4-disp-dc649372-v1-0-3dd14fffb92b@proton.me/
[2] https://lore.kernel.org/all/20261210-b4-disp-8f62f040-v1-0-787a36f1a1dc@proton.me/

---
Bryam Vargas (4):
      wifi: mt76: unregister the LED when ieee80211_register_hw() fails
      wifi: mt76: usb: destroy the page pool when the RX entry allocation fails
      wifi: mt76: mt792x: do not reset the USB device during a system sleep
      wifi: mt76: do not send MCU commands on a hung USB bus

 drivers/net/wireless/mediatek/mt76/mac80211.c   | 10 ++++++++--
 drivers/net/wireless/mediatek/mt76/mcu.c        |  3 ++-
 drivers/net/wireless/mediatek/mt76/mt792x_usb.c |  9 +++++++--
 drivers/net/wireless/mediatek/mt76/usb.c        |  5 ++++-
 4 files changed, 21 insertions(+), 6 deletions(-)
---
base-commit: b46b0a6506b6880c791b38c115ee236fcba2d65d
change-id: 20261214-b4-disp-5716648d-e964ae8e33a6

Best regards,
--  
Bryam Vargas <hexlabsecurity@proton.me>


