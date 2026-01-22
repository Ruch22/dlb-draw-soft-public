package lk.tfc.dlblotterydraw;

public class ValidateForm extends javax.swing.JFrame {
    
    private DrawScreen parentFrame;
    
    public ValidateForm(DrawScreen parentFrame) {
        this.parentFrame = parentFrame;
        initComponents();
    }

    @SuppressWarnings("unchecked")
    // <editor-fold defaultstate="collapsed" desc="Generated Code">//GEN-BEGIN:initComponents
    private void initComponents() {

        jPanel1 = new javax.swing.JPanel();
        jLabel1 = new javax.swing.JLabel();
        jLabel2 = new javax.swing.JLabel();
        jLabel3 = new javax.swing.JLabel();
        txtNo2 = new javax.swing.JTextField();
        jLabel4 = new javax.swing.JLabel();
        txtNo3 = new javax.swing.JTextField();
        jLabel5 = new javax.swing.JLabel();
        txtNo4 = new javax.swing.JTextField();
        txtZod = new javax.swing.JTextField();
        lblZod = new javax.swing.JLabel();
        lblEngLet = new javax.swing.JLabel();
        txtEngLet = new javax.swing.JTextField();
        lblSupNo = new javax.swing.JLabel();
        txtSupNo = new javax.swing.JTextField();
        btnValidate = new javax.swing.JButton();
        txtNo1 = new javax.swing.JTextField();
        lblSec = new javax.swing.JLabel();
        txtSec = new javax.swing.JTextField();
        lblSec2 = new javax.swing.JLabel();
        txtSec2 = new javax.swing.JTextField();

        setDefaultCloseOperation(javax.swing.WindowConstants.DISPOSE_ON_CLOSE);
        setTitle("TOPPAN - DLB DRAW SOFTWARE v15.9");
        setResizable(false);

        jPanel1.setBackground(new java.awt.Color(0, 153, 51));

        jLabel1.setFont(new java.awt.Font("Segoe UI", 1, 22)); // NOI18N
        jLabel1.setForeground(new java.awt.Color(255, 255, 255));
        jLabel1.setHorizontalAlignment(javax.swing.SwingConstants.CENTER);
        jLabel1.setText("VALIDATE NUMBERS");

        javax.swing.GroupLayout jPanel1Layout = new javax.swing.GroupLayout(jPanel1);
        jPanel1.setLayout(jPanel1Layout);
        jPanel1Layout.setHorizontalGroup(
            jPanel1Layout.createParallelGroup(javax.swing.GroupLayout.Alignment.LEADING)
            .addComponent(jLabel1, javax.swing.GroupLayout.Alignment.TRAILING, javax.swing.GroupLayout.DEFAULT_SIZE, javax.swing.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)
        );
        jPanel1Layout.setVerticalGroup(
            jPanel1Layout.createParallelGroup(javax.swing.GroupLayout.Alignment.LEADING)
            .addComponent(jLabel1, javax.swing.GroupLayout.Alignment.TRAILING, javax.swing.GroupLayout.DEFAULT_SIZE, 40, Short.MAX_VALUE)
        );

        jLabel2.setBackground(new java.awt.Color(255, 255, 255));
        jLabel2.setHorizontalAlignment(javax.swing.SwingConstants.CENTER);
        jLabel2.setText("NO 1");

        jLabel3.setBackground(new java.awt.Color(255, 255, 255));
        jLabel3.setHorizontalAlignment(javax.swing.SwingConstants.CENTER);
        jLabel3.setText("NO 2");

        txtNo2.setEditable(false);
        txtNo2.setFont(new java.awt.Font("Segoe UI", 1, 60)); // NOI18N
        txtNo2.setHorizontalAlignment(javax.swing.JTextField.CENTER);
        txtNo2.setText("00");
        txtNo2.setMinimumSize(new java.awt.Dimension(84, 87));

        jLabel4.setBackground(new java.awt.Color(255, 255, 255));
        jLabel4.setHorizontalAlignment(javax.swing.SwingConstants.CENTER);
        jLabel4.setText("NO 3");

        txtNo3.setEditable(false);
        txtNo3.setFont(new java.awt.Font("Segoe UI", 1, 60)); // NOI18N
        txtNo3.setHorizontalAlignment(javax.swing.JTextField.CENTER);
        txtNo3.setText("00");
        txtNo3.setMinimumSize(new java.awt.Dimension(84, 87));

        jLabel5.setBackground(new java.awt.Color(255, 255, 255));
        jLabel5.setHorizontalAlignment(javax.swing.SwingConstants.CENTER);
        jLabel5.setText("NO 4");

        txtNo4.setEditable(false);
        txtNo4.setFont(new java.awt.Font("Segoe UI", 1, 60)); // NOI18N
        txtNo4.setHorizontalAlignment(javax.swing.JTextField.CENTER);
        txtNo4.setText("00");
        txtNo4.setMinimumSize(new java.awt.Dimension(84, 87));

        txtZod.setEditable(false);
        txtZod.setFont(new java.awt.Font("Zodiac", 0, 78)); // NOI18N
        txtZod.setHorizontalAlignment(javax.swing.JTextField.CENTER);
        txtZod.setText("A");

        lblZod.setBackground(new java.awt.Color(255, 255, 255));
        lblZod.setHorizontalAlignment(javax.swing.SwingConstants.CENTER);
        lblZod.setText("ZODIAC SYMBOL");

        lblEngLet.setBackground(new java.awt.Color(255, 255, 255));
        lblEngLet.setHorizontalAlignment(javax.swing.SwingConstants.CENTER);
        lblEngLet.setText("ENGLISH LETTER");

        txtEngLet.setEditable(false);
        txtEngLet.setFont(new java.awt.Font("Segoe UI", 1, 60)); // NOI18N
        txtEngLet.setHorizontalAlignment(javax.swing.JTextField.CENTER);
        txtEngLet.setText("00");

        lblSupNo.setBackground(new java.awt.Color(255, 255, 255));
        lblSupNo.setHorizontalAlignment(javax.swing.SwingConstants.CENTER);
        lblSupNo.setText("SUPER NO");

        txtSupNo.setEditable(false);
        txtSupNo.setFont(new java.awt.Font("Segoe UI", 1, 60)); // NOI18N
        txtSupNo.setHorizontalAlignment(javax.swing.JTextField.CENTER);
        txtSupNo.setText("00");

        btnValidate.setBackground(new java.awt.Color(0, 102, 255));
        btnValidate.setFont(new java.awt.Font("Segoe UI", 1, 18)); // NOI18N
        btnValidate.setForeground(new java.awt.Color(255, 255, 255));
        btnValidate.setText("VALIDATE");
        btnValidate.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                btnValidateActionPerformed(evt);
            }
        });

        txtNo1.setEditable(false);
        txtNo1.setFont(new java.awt.Font("Segoe UI", 1, 60)); // NOI18N
        txtNo1.setHorizontalAlignment(javax.swing.JTextField.CENTER);
        txtNo1.setText("00");
        txtNo1.setMinimumSize(new java.awt.Dimension(84, 87));

        lblSec.setBackground(new java.awt.Color(255, 255, 255));
        lblSec.setHorizontalAlignment(javax.swing.SwingConstants.CENTER);
        lblSec.setText("SECOND CHANCE 1");

        txtSec.setEditable(false);
        txtSec.setFont(new java.awt.Font("Segoe UI", 1, 60)); // NOI18N
        txtSec.setHorizontalAlignment(javax.swing.JTextField.CENTER);
        txtSec.setText("00");

        lblSec2.setBackground(new java.awt.Color(255, 255, 255));
        lblSec2.setHorizontalAlignment(javax.swing.SwingConstants.CENTER);
        lblSec2.setText("SECOND CHANCE 2");

        txtSec2.setEditable(false);
        txtSec2.setFont(new java.awt.Font("Segoe UI", 1, 60)); // NOI18N
        txtSec2.setHorizontalAlignment(javax.swing.JTextField.CENTER);
        txtSec2.setText("00");

        javax.swing.GroupLayout layout = new javax.swing.GroupLayout(getContentPane());
        getContentPane().setLayout(layout);
        layout.setHorizontalGroup(
            layout.createParallelGroup(javax.swing.GroupLayout.Alignment.LEADING)
            .addComponent(jPanel1, javax.swing.GroupLayout.DEFAULT_SIZE, javax.swing.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)
            .addGroup(layout.createSequentialGroup()
                .addGap(47, 47, 47)
                .addGroup(layout.createParallelGroup(javax.swing.GroupLayout.Alignment.TRAILING)
                    .addGroup(layout.createParallelGroup(javax.swing.GroupLayout.Alignment.TRAILING, false)
                        .addComponent(txtSec)
                        .addComponent(lblZod, javax.swing.GroupLayout.Alignment.LEADING, javax.swing.GroupLayout.DEFAULT_SIZE, javax.swing.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)
                        .addComponent(txtZod, javax.swing.GroupLayout.Alignment.LEADING)
                        .addComponent(btnValidate, javax.swing.GroupLayout.Alignment.LEADING, javax.swing.GroupLayout.DEFAULT_SIZE, javax.swing.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)
                        .addGroup(layout.createSequentialGroup()
                            .addGroup(layout.createParallelGroup(javax.swing.GroupLayout.Alignment.TRAILING, false)
                                .addComponent(txtEngLet, javax.swing.GroupLayout.Alignment.LEADING)
                                .addComponent(lblEngLet, javax.swing.GroupLayout.Alignment.LEADING, javax.swing.GroupLayout.DEFAULT_SIZE, 195, Short.MAX_VALUE))
                            .addGap(46, 46, 46)
                            .addGroup(layout.createParallelGroup(javax.swing.GroupLayout.Alignment.LEADING)
                                .addComponent(txtSupNo, javax.swing.GroupLayout.PREFERRED_SIZE, 190, javax.swing.GroupLayout.PREFERRED_SIZE)
                                .addComponent(lblSupNo, javax.swing.GroupLayout.PREFERRED_SIZE, 190, javax.swing.GroupLayout.PREFERRED_SIZE)))
                        .addGroup(javax.swing.GroupLayout.Alignment.LEADING, layout.createSequentialGroup()
                            .addGroup(layout.createParallelGroup(javax.swing.GroupLayout.Alignment.LEADING, false)
                                .addComponent(jLabel2, javax.swing.GroupLayout.DEFAULT_SIZE, javax.swing.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)
                                .addComponent(txtNo1, javax.swing.GroupLayout.DEFAULT_SIZE, javax.swing.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE))
                            .addGap(33, 33, 33)
                            .addGroup(layout.createParallelGroup(javax.swing.GroupLayout.Alignment.LEADING, false)
                                .addComponent(txtNo2, javax.swing.GroupLayout.DEFAULT_SIZE, javax.swing.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)
                                .addComponent(jLabel3, javax.swing.GroupLayout.PREFERRED_SIZE, 84, javax.swing.GroupLayout.PREFERRED_SIZE))
                            .addGap(31, 31, 31)
                            .addGroup(layout.createParallelGroup(javax.swing.GroupLayout.Alignment.LEADING, false)
                                .addComponent(txtNo3, javax.swing.GroupLayout.DEFAULT_SIZE, javax.swing.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)
                                .addComponent(jLabel4, javax.swing.GroupLayout.PREFERRED_SIZE, 84, javax.swing.GroupLayout.PREFERRED_SIZE))
                            .addGap(31, 31, 31)
                            .addGroup(layout.createParallelGroup(javax.swing.GroupLayout.Alignment.LEADING, false)
                                .addComponent(txtNo4, javax.swing.GroupLayout.DEFAULT_SIZE, javax.swing.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)
                                .addComponent(jLabel5, javax.swing.GroupLayout.PREFERRED_SIZE, 84, javax.swing.GroupLayout.PREFERRED_SIZE)))
                        .addComponent(lblSec, javax.swing.GroupLayout.DEFAULT_SIZE, javax.swing.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE))
                    .addComponent(lblSec2, javax.swing.GroupLayout.PREFERRED_SIZE, 431, javax.swing.GroupLayout.PREFERRED_SIZE))
                .addContainerGap(46, Short.MAX_VALUE))
            .addGroup(javax.swing.GroupLayout.Alignment.TRAILING, layout.createSequentialGroup()
                .addComponent(txtSec2, javax.swing.GroupLayout.PREFERRED_SIZE, 431, javax.swing.GroupLayout.PREFERRED_SIZE)
                .addGap(46, 46, 46))
        );
        layout.setVerticalGroup(
            layout.createParallelGroup(javax.swing.GroupLayout.Alignment.LEADING)
            .addGroup(layout.createSequentialGroup()
                .addComponent(jPanel1, javax.swing.GroupLayout.PREFERRED_SIZE, javax.swing.GroupLayout.DEFAULT_SIZE, javax.swing.GroupLayout.PREFERRED_SIZE)
                .addPreferredGap(javax.swing.LayoutStyle.ComponentPlacement.RELATED)
                .addGroup(layout.createParallelGroup(javax.swing.GroupLayout.Alignment.LEADING)
                    .addComponent(jLabel2)
                    .addGroup(layout.createSequentialGroup()
                        .addComponent(jLabel3)
                        .addGap(4, 4, 4)
                        .addGroup(layout.createParallelGroup(javax.swing.GroupLayout.Alignment.BASELINE)
                            .addComponent(txtNo2, javax.swing.GroupLayout.PREFERRED_SIZE, javax.swing.GroupLayout.DEFAULT_SIZE, javax.swing.GroupLayout.PREFERRED_SIZE)
                            .addComponent(txtNo1, javax.swing.GroupLayout.PREFERRED_SIZE, javax.swing.GroupLayout.DEFAULT_SIZE, javax.swing.GroupLayout.PREFERRED_SIZE)))
                    .addGroup(layout.createSequentialGroup()
                        .addComponent(jLabel4)
                        .addGap(4, 4, 4)
                        .addComponent(txtNo3, javax.swing.GroupLayout.PREFERRED_SIZE, javax.swing.GroupLayout.DEFAULT_SIZE, javax.swing.GroupLayout.PREFERRED_SIZE))
                    .addGroup(layout.createSequentialGroup()
                        .addComponent(jLabel5)
                        .addGap(4, 4, 4)
                        .addComponent(txtNo4, javax.swing.GroupLayout.PREFERRED_SIZE, javax.swing.GroupLayout.DEFAULT_SIZE, javax.swing.GroupLayout.PREFERRED_SIZE)))
                .addPreferredGap(javax.swing.LayoutStyle.ComponentPlacement.UNRELATED, javax.swing.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)
                .addComponent(lblZod)
                .addGap(4, 4, 4)
                .addComponent(txtZod, javax.swing.GroupLayout.PREFERRED_SIZE, 101, javax.swing.GroupLayout.PREFERRED_SIZE)
                .addPreferredGap(javax.swing.LayoutStyle.ComponentPlacement.UNRELATED, javax.swing.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)
                .addComponent(lblSec)
                .addPreferredGap(javax.swing.LayoutStyle.ComponentPlacement.RELATED)
                .addComponent(txtSec, javax.swing.GroupLayout.PREFERRED_SIZE, 79, javax.swing.GroupLayout.PREFERRED_SIZE)
                .addPreferredGap(javax.swing.LayoutStyle.ComponentPlacement.UNRELATED, javax.swing.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)
                .addComponent(lblSec2)
                .addPreferredGap(javax.swing.LayoutStyle.ComponentPlacement.RELATED)
                .addComponent(txtSec2, javax.swing.GroupLayout.PREFERRED_SIZE, 79, javax.swing.GroupLayout.PREFERRED_SIZE)
                .addPreferredGap(javax.swing.LayoutStyle.ComponentPlacement.UNRELATED)
                .addGroup(layout.createParallelGroup(javax.swing.GroupLayout.Alignment.BASELINE)
                    .addComponent(lblEngLet)
                    .addComponent(lblSupNo))
                .addGap(4, 4, 4)
                .addGroup(layout.createParallelGroup(javax.swing.GroupLayout.Alignment.BASELINE)
                    .addComponent(txtEngLet, javax.swing.GroupLayout.PREFERRED_SIZE, 79, javax.swing.GroupLayout.PREFERRED_SIZE)
                    .addComponent(txtSupNo, javax.swing.GroupLayout.PREFERRED_SIZE, 79, javax.swing.GroupLayout.PREFERRED_SIZE))
                .addGap(18, 18, 18)
                .addComponent(btnValidate, javax.swing.GroupLayout.PREFERRED_SIZE, 44, javax.swing.GroupLayout.PREFERRED_SIZE)
                .addContainerGap(15, Short.MAX_VALUE))
        );

        pack();
    }// </editor-fold>//GEN-END:initComponents

    private void btnValidateActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_btnValidateActionPerformed
        parentFrame.setNosValidation(true);
        this.setVisible(false);
    }//GEN-LAST:event_btnValidateActionPerformed

    public void setValues(String ticketCode, String no1, String no2, String no3, String no4, String zod, String let, String sup, String scNo, String scNo2){
        txtNo1.setText(no1);
        txtNo2.setText(no2);
        txtNo3.setText(no3);
        txtNo4.setText(no4);
        txtZod.setText(zod);
        txtEngLet.setText(let);
        txtSupNo.setText(sup);
        txtSec.setText(scNo);
        txtSec2.setText(scNo2);
        
        if (ticketCode.equals("LW")){
            lblEngLet.setVisible(false);
            lblSupNo.setVisible(false);
            txtEngLet.setVisible(false);
            txtSupNo.setVisible(false);
            
            lblSec.setVisible(false);
            txtSec.setVisible(false);
            lblSec2.setVisible(false);
            txtSec2.setVisible(false);
        }
        else if (ticketCode.equals("KP")){
            lblZod.setVisible(false);
            txtZod.setVisible(false);
            lblSec.setVisible(false);
            txtSec.setVisible(false);
            lblSec2.setVisible(false);
            txtSec2.setVisible(false);
        }
    }

    // Variables declaration - do not modify//GEN-BEGIN:variables
    private javax.swing.JButton btnValidate;
    private javax.swing.JLabel jLabel1;
    private javax.swing.JLabel jLabel2;
    private javax.swing.JLabel jLabel3;
    private javax.swing.JLabel jLabel4;
    private javax.swing.JLabel jLabel5;
    private javax.swing.JPanel jPanel1;
    private javax.swing.JLabel lblEngLet;
    private javax.swing.JLabel lblSec;
    private javax.swing.JLabel lblSec2;
    private javax.swing.JLabel lblSupNo;
    private javax.swing.JLabel lblZod;
    private javax.swing.JTextField txtEngLet;
    private javax.swing.JTextField txtNo1;
    private javax.swing.JTextField txtNo2;
    private javax.swing.JTextField txtNo3;
    private javax.swing.JTextField txtNo4;
    private javax.swing.JTextField txtSec;
    private javax.swing.JTextField txtSec2;
    private javax.swing.JTextField txtSupNo;
    private javax.swing.JTextField txtZod;
    // End of variables declaration//GEN-END:variables
}
