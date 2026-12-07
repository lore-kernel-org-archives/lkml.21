Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681969;
	b=DHSyoivNkVzE5QqshHYWAOEWyMU1XWv4Jlw9DvdAWH2gfr0vQOWgVwnPtSSu8qzocBgv
	 ixKMuBluqXKV9efiOyUM+j5bAJ9dp8EKuk+EEMb+OsTrU1OPFlpQXgrvrIn0QTgngki2T
	 GXiqFuxB5qK2ZK9wUaJ1lyhVN8c1Vqn4vQjcw7FV+4gs0MJqOchDR5sWm9femhmjBVLGe
	 Vjiget1budrqc1TkL1IFPdr8RQ+m/acfoAaum8Yxpi8y+2VmK8HMhc1Ikdg5T9fexBKrf
	 fXGw0VxWxbIebYQQhhALyn7HI5tLg59MQ/1pHaU+egKvO5HXvusxF5BkSBpAmzYpSxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=QveBbS92LU68mQa6yhZ7rSP9oEn8QN77VaCiFRguxUE=;
	b=Ie4Gg7KSBF42ats59yhialQstIdEW0gC6ZiVlTVwZnXd2bNwyL5aqqEuKH18hKXKCIE6
	 NJJ3AxN5OcnGemsR/g339dPRqacvOxWeNAwgQK++JOEhz/zQF32dD1c+BWh2WVfFb3PdN
	 Oa4Xr+qZr1O8NrouUsPGjDE/IxzXkLycADFCcg+sLDl8nvfSJMRkV9vSroUesMpKc7yQr
	 e+iQnG9+i4BUhVqg8HsQzlLMoT9ClnJGYyDI8vQI7JKEgN67ZtU84h+GKSQIFn8qCOKp5
	 WBYKmJn2S7hnFWJZ2/9pzPv2zccDRT9AfWXWZSMBkjXB11uWMUyuOLVOM8wSjOpr7FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=kSq5cJ+f;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06FBF606A32F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:19:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06FBF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=kSq5cJ+f
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3869f03af6aso375537eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:19:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796681968; x=1797286768; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QveBbS92LU68mQa6yhZ7rSP9oEn8QN77VaCiFRguxUE=;
        b=kSq5cJ+fLdzUVYWjyawzUQVVnn+nXjRyT8I8qnrjBO3guyJAovBKvF0UbBgDAUTEsX
         OObI5cogu4wXbwa3MYXkc3nfPRT5qqYHOiibECj7IDE14FTovAMcbdyYGuVphvMb0cYA
         UJGYtW/drEW1SYT2OWfUTDEsN4AFv5fmEuXiA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681968; x=1797286768;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QveBbS92LU68mQa6yhZ7rSP9oEn8QN77VaCiFRguxUE=;
        b=D8kwxbP629vA/yfQ2xqxDOoRmtJcd69I1e6AyugBIIPV8UQWIvHG58b8byIOcjWalb
         wcYB9S24eJwEI8PT2NKlZELigY26loFJjbIYbz+EYaW5VvNcETUkLkF+FvsL9dHgPEFa
         Lxqew8Avn7hl/+w/b53v7j+VCgmkK3D8QOkDxiMlBL3coHyc+5wndJcGfy2G+T5eijDL
         6mVh9i03re9PejCsSG/cPYJ0joXf9y/e64mhtB6DCVB6zxH4+6UehqxTQCJ41DW4P0Rp
         WgIlZKw2l4GZqYmkbcNh8jJx4sNqlHKkEGxM9N7Wnd2VGc9mhHs2H6QC6qBonEQ32n9j
         P3eQ==
X-Forwarded-Encrypted: i=1; AL+hErHs+cu3dIPTzhtXt6eX/WvmJtsbdF5u8PAcXAq12Y9APXcALuKh83pD2nHtvfuH8kKLG7lGE3yF+dfUDqw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhz5sgjXDAyYt4igUkIMb8Vpq2S4D5Fh0uP8yvZO2/7pqeqd+H
	MukPfTPKijSnPaiV3R0HPe5hsOvxUj7use4ZoKdGI/Md09KjJTVn3UwQzYuodYvcwg==
X-Gm-Gg: AZFdTZcsqdWzyj+CPoLS5BXf5Sx3QeCy6PoUzPpeaCHy/LW+OBVpe0h8FcNCTYdmugI
	pl9GaG6JLcX3F3kLP2eFMnwCGo8tKrX/FIxy+E85x6C3OQ8Nnu3jyF/ze7k4xA2BFFsvMXgB5Dr
	0pwLr1YrQ0K9juMIh2yNSc7jrcMykjMnQNnJZbLDByLXB7zJnHhVo/jnlhlUJs28MdKHiAgQiM3
	hT/pgVq1vV4cWkWXZyecxY2IytNqq+Ev85t11+6oQhHo0Grsrn5SJMJ1+kfeY8fbRZWwj0K9x2l
	9Zo2NSESmTWPLzKsr1Qmaptebf4mSTMqQgqSsJfZZg6aGwQzs+ByQfFgGzwhPlek82qUlEe1Jy5
	sFRjSEk5OLpz06lgKj1mH2/TuAg5/Nvjf9L0ruKRdwe6DOeaijDp8rtO02iB2Jry7iCvt1gP7oP
	XZxfQ4ojPAVFXh+GqccT8GLhVroUJvAiskR2yT6chNqg6KBLSYtvVEf27FLQxrU7Wb/MHJM0WEf
	RZnk2JqrzxYA86X+KF1/VaOt/NUxTG+fH3gVRvZhTGX0/9wQRICdz580sPz8u1qOE3BTpxITcZi
	6E6gZzZqQJzApluuq1u+6aN2rIyKXlYp1Wkk46SQH+5r2MgThKBVjnK/efO5XVaH9icDQhgwGVo
	MN51ofCLXaNsYLZU=
X-Received: by 2002:a05:7300:d20b:b0:387:632e:ab64 with SMTP id 5a478bee46e88-389abe1baf3mr788847eec.13.1796681967740;
        Mon, 07 Dec 2026 14:19:27 -0800 (PST)
Received: from dianders.sjc.corp.google.com ([2a00:79e0:2e7c:8:f608:afbc:4202:95da])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207adecsm49736897eec.3.2026.12.07.14.19.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:19:26 -0800 (PST)
From: Douglas Anderson <dianders@chromium.org>
To: Jassi Brar <jassisinghbrar@gmail.com>
Cc: Lucas Wei <lucaswei@google.com>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Joonwon Kang <joonwonkang@google.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Subhash Jadavani <sjadavani@google.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Brian Norris <briannorris@chromium.org>,
	Douglas Anderson <dianders@chromium.org>,
	Conor Dooley <conor+dt@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org
Subject: [PATCH v3 0/4] mailbox: Improve the mbox core then introduce the goog-mba driver
Date: Mon,  7 Dec 2026 14:17:55 -0800
Message-ID: <20261207221902.1761867-1-dianders@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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


The goal of this series is to land support for the goog-mba (MailBox
Array) IP block that's present in Pixel 10 phones.

As can be seen in the device-tree bindings for the goog-mba IP block,
the mailbox IP block in Pixel 10 phones is fairly sophisticated.
Notably:
* It has hardware features that support queuing, meaning that more
  than one mailbox message can be pending at a time.
* The "channels" in a given mailbox array aren't homogeneous. Each
  "channel" in the mailbox array can have a different amount of memory
  for messages. Really, the "channels" in a mailbox are considered to
  be full single-channel mailboxes and a grouping of mailboxes is
  considered a "mailbox array" (hence the IP block being named "mba").

In order to cleanly support `goog-mba`, improvements are made to the
mailbox core to allow `#mbox-cells = <0>` without a custom xlate and
to allow mailbox drivers that have more than one sub-node (`fwnode`).
For TX queue mode, as suggested in v1 review, `goog-mba` exposes each
hardware queue slot as a virtual mailbox channel rather than adding
queueing support to the mailbox core.

This is a fairly big rewrite from the downstream MBA driver shipping
on Pixel 10 phones, which jumped through some awkward hoops because of
the way it got queuing to work. It has been tested on a Pixel 10 Pro
XL (Mustang) together with work-in-progress Laguna CPM, pinctrl, PCIe,
and RTC drivers.

Links to previous versions:
v1: https://lore.kernel.org/r/20260714222338.2965707-1-dianders@chromium.org/
v2: https://lore.kernel.org/r/20261023235408.3063350-1-dianders@chromium.org/

Changes in v3:
- Update #mbox-cells = <0> patch desc (Jassi)
- Add comment to fw_mbox_index_xlate (Jassi)
- Use core.yaml# instead of base.yaml# for $schema (Sashiko).
- Use 4-space indentation in the example DTS (Sashiko).
- Require both Host and Global reg entries for google,lga-mailbox-array
  and drop "(if they exist)" / "(not present on newer IP blocks)"
  wording (Krzysztof).
- Document the 0x1000-byte stride between mailbox sub-nodes and how
  each offset maps to its index in the global registers (Jassi).
- Expand the example to show a mailbox array with sparse slots and
  mixed queued, non-queued, and doorbell-only mailboxes (Krzysztof).
- Enforce that google,mba-queue-mode requires exactly one of non-zero
  google,rx-payload-words or google,tx-payload-words, and set minimum: 1
  for google,tx-payload-words.
- Move the binding's MAINTAINERS entry into this patch.
- Fix typos in queued RX/TX descriptions ("fixed-size" and
  "fixed-sized payload" -> "fixed-size payload").
- Add ARCH_GOOGLE || COMPILE_TEST, OF, and HAS_IOMEM dependencies in
  Kconfig (Jassi).
- Change payload_words from u8 to u16 in goog_mba_{tx,rx}_msg so 256
  words does not truncate to 0 (Jassi), and cap hardware-reported
  buffer size at 256 words.
- Add top-level kernel-doc headers for structs in goog-mba-message.h
  (Jassi) and goog-mba-priv.h, and fix stale/minor member and section
  comments in goog-mba-priv.h.
- Fix TRACE_INCLUDE_PATH to ../../drivers/mailbox and trace RX before
  advancing rx_idx (Jassi).
- Guard memcpy() in payload tracepoints so zero-payload transfers do
  not call memcpy(..., NULL, 0).
- Remove unused headers/macros, add direct includes, drop double blank
  line, use unsigned loop counters, and rename platform_driver to
  goog_mba_driver (Jassi).
- Use BIT() for SET_HOST_IRQ and CLIENT_IRQ_STATUS_* definitions and
  devm_mutex_init() for startup_lock.
- Validate payload pointer when payload_words > 0 (Jassi).
- Reject init flag outside queue mode and check RX-only queued TX
  before payload size in goog_mba_send_data().
- Write TX queue init messages at index 0 (resetting tx_idx before
  writing rather than only afterward) and reject overlapping init or
  regular TX sends while an init or prior TX message is in flight.
- Add a reset_queue output flag to struct goog_mba_rx_msg so queue-mode
  clients can reset rx_idx to 0 on a remote reset message.
- Only enable ACK_INT (and ENABLE_HOST_AUTO_ACK) on TX-only queued
  mailboxes and MSG_INT on RX-only queued mailboxes (Jassi).
- Mask CLIENT_IRQ_STATUS reads to enabled direction bits and bound the
  queued RX drain loop to one hardware queue per IRQ in goog_mba_isr().
- Use spinlock_irqsave in goog_mba_handle_tx_interrupt() (safe under
  threadirqs), pop completed tx_fifo entries into a staging array under
  the same lock acquisition that updates outstanding_msgs, and keep
  software outstanding_msgs unchanged if hardware reports a larger
  count.
- Track active channels in a bitmap to reject late sends during
  shutdown, clear freed channels from tx_fifo, synchronize_irq() if
  other channels remain active, and clear CLIENT_IRQ_CONFIG then poll
  CLIENT_OUTSTANDING_MSG == 0 when the last channel shuts down.
- On startup (0 -> 1 active channels), fail with -EBUSY if hardware
  still reports outstanding TX messages, reset tx_fifo/tx_idx/rx_idx
  locklessly while the IRQ is disabled, clear stale ACK_INT without
  touching MSG_INT, and write CLIENT_IRQ_CONFIG.
- Derive global register index from the untranslated child reg offset
  divided by CLIENT_REG_STRIDE instead of masking the physical address
  with magic constants (Jassi), fixing non-128 KiB aligned MBA
  instances and checking #address-cells, alignment, child register
  window size, and global region bounds.
- Drop optional-global CLIENT_NUM_MSG_REG fallback to match the updated
  DT binding (Krzysztof) and map the global resource once (Jassi).
- Move IRQ setup/request after buffer/lock initialization and right
  before registering the mailbox controller (Jassi).
- Move the DT binding's MAINTAINERS entry into the bindings patch.

Changes in v2:
- Rename binding file to google,lga-mailbox-array.yaml.
- Drop generic "google,mailbox-array" fallback compatible.
- Add "google,tx-payload-words" property for queue-mode TX message size.
- Remove unused labels in DT example.
- Drop "dt-bindings: mailbox: Don't require #mbox-cells to be 1"
  (handled by deleting old mailbox.txt and updating dt-schema).
- Drop "mailbox: Simplify circular queue math with mod arithmetic" and
  "mailbox: Add support for mailbox controllers that can queue".
- Expose a mailbox channel per TX queue slot instead of adding
  `has_queue` to the mailbox core.
- For queue mode, read `google,tx-payload-words` from DT instead of
  detecting TX payload size on the first transfer.
- Match "google,lga-mailbox-array" instead of "google,mailbox-array".
- Move MAINTAINERS entries under GOOGLE TENSOR SoC SUPPORT.
- Use guard(spinlock_irqsave) and scoped_guard(spinlock).

Douglas Anderson (4):
  mailbox: Allow #mbox-cells = <0> without specifying a custom xlate
  mailbox: Find a matching mailbox by fwnode rather than device
  dt-bindings: mailbox: goog-mba: Add goog-mba mailbox bindings
  mailbox: goog-mba: Introduce the goog-mba mailbox driver

 .../mailbox/google,lga-mailbox-array.yaml     | 269 ++++++
 MAINTAINERS                                   |   3 +
 drivers/mailbox/Kconfig                       |  11 +
 drivers/mailbox/Makefile                      |   2 +
 drivers/mailbox/goog-mba-priv.h               | 171 ++++
 drivers/mailbox/goog-mba-trace.h              | 187 ++++
 drivers/mailbox/goog-mba.c                    | 796 ++++++++++++++++++
 drivers/mailbox/mailbox.c                     |  20 +-
 include/linux/mailbox/goog-mba-message.h      |  65 ++
 include/linux/mailbox_controller.h            |   4 +
 10 files changed, 1526 insertions(+), 2 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/mailbox/google,lga-mailbox-array.yaml
 create mode 100644 drivers/mailbox/goog-mba-priv.h
 create mode 100644 drivers/mailbox/goog-mba-trace.h
 create mode 100644 drivers/mailbox/goog-mba.c
 create mode 100644 include/linux/mailbox/goog-mba-message.h

-- 
2.56.1.987.g2ec0ab4260-goog

